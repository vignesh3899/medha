
package com.example.nexus_ai

import android.os.Bundle
import android.app.Activity
import android.content.Intent
import android.provider.CalendarContract
import com.arm.aichat.AiChat
import com.arm.aichat.InferenceEngine
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodChannel
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.Job
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.cancel
import kotlinx.coroutines.flow.collect
import kotlinx.coroutines.flow.first
import kotlinx.coroutines.launch
import kotlinx.coroutines.sync.Mutex
import kotlinx.coroutines.sync.withLock
import kotlinx.coroutines.withTimeout
import java.io.File

class MainActivity : FlutterActivity() {

    companion object {
        private const val METHOD_CHANNEL = "nexus/ai"
        private const val EVENT_CHANNEL = "nexus/ai/tokens"

        private const val MODEL_NAME = "Qwen3-1.7B-Q4_K_M.gguf"

        private const val SYSTEM_PROMPT =
            "You are MEDHA, a helpful and precise offline assistant. " +
            "Give clear, useful answers. If you are uncertain, say so. " +
            "/no_think"
    }

    private val scope = CoroutineScope(SupervisorJob() + Dispatchers.Main)
    private val loadMutex = Mutex()

    private lateinit var inferenceEngine: InferenceEngine

    private var pick: MethodChannel.Result? = null
    private var modelReady = false
    private var used = false
    private var generationJob: Job? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        inferenceEngine = AiChat.getInferenceEngine(applicationContext)

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            METHOD_CHANNEL
        ).setMethodCallHandler { call, result ->

            when (call.method) {
                "ready" -> {
                    scope.launch {
                        try {
                            ensureModelLoaded()
                            result.success(true)
                        } catch (e: Exception) {
                            android.util.Log.e(
                                "MEDHA_NATIVE",
                                "MODEL LOADING FAILED",
                                e
                            )

                            result.error(
                                "MODEL_LOAD_FAILED",
                                e.toString(),
                                android.util.Log.getStackTraceString(e)
                            )
                        }
                    }
                }

                else -> result.notImplemented()
            }
        }

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "medha/tools")
            .setMethodCallHandler { call, result ->
                try {
                    when (call.method) {
                        "calendar" -> {
                            startActivity(Intent(Intent.ACTION_INSERT)
                                .setData(CalendarContract.Events.CONTENT_URI)
                                .putExtra(CalendarContract.Events.TITLE, call.arguments as String))
                            result.success(null)
                        }
                        "pickText" -> {
                            pick?.success(null)
                            pick = result
                            startActivityForResult(Intent(Intent.ACTION_OPEN_DOCUMENT)
                                .addCategory(Intent.CATEGORY_OPENABLE)
                                .setType("text/*"), 41)
                        }
                        else -> result.notImplemented()
                    }
                } catch (e: Exception) {
                    pick = null
                    result.error("TOOL", "No app can do this", null)
                }
            }

        EventChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            EVENT_CHANNEL
        ).setStreamHandler(object : EventChannel.StreamHandler {

            override fun onListen(arguments: Any?, events: EventChannel.EventSink) {
                val prompt = arguments as? String

                if (prompt.isNullOrBlank()) {
                    events.error("EMPTY_PROMPT", "Prompt is empty", null)
                    return
                }

                generationJob?.cancel()

                generationJob = scope.launch {
                    try {
                        // The app sends the full history each time, so reset the
                        // engine to avoid duplicated or cross-chat context.
                        if (used) {
                            inferenceEngine.cleanUp()
                            modelReady = false
                            used = false
                        }
                        ensureModelLoaded()
                        used = true

                        inferenceEngine.sendUserPrompt(prompt, 512).collect { token ->
                            events.success(token)
                        }

                        events.endOfStream()
                    } catch (e: Exception) {
                        events.error(
                            "GENERATION_FAILED",
                            e.message ?: "Generation failed",
                            null
                        )
                    }
                }
            }

            override fun onCancel(arguments: Any?) {
                generationJob?.cancel()
                generationJob = null
            }
        })
    }

    private suspend fun ensureModelLoaded() {
        loadMutex.withLock {
            if (modelReady) return

            val modelDirectory = getExternalFilesDir("models")
                ?: throw IllegalStateException("Model directory unavailable")

            val modelFile = File(modelDirectory, MODEL_NAME)

            if (!modelFile.exists()) {
                throw IllegalStateException(
                    "Model file not found: ${modelFile.absolutePath}"
                )
            }

            if (!modelFile.canRead()) {
                throw IllegalStateException("Model file is not readable")
            }

            withTimeout(60_000) {
                inferenceEngine.state.first {
                    it is InferenceEngine.State.Initialized
                }
            }

            inferenceEngine.loadModel(modelFile.absolutePath)

            // Required by this AAR after loading the model.
            inferenceEngine.setSystemPrompt(SYSTEM_PROMPT)

            modelReady = true
        }
    }

    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        if (requestCode != 41) return
        val result = pick ?: return
        pick = null
        val uri = data?.data
        if (resultCode != Activity.RESULT_OK || uri == null) return result.success(null)
        try {
            val buffer = CharArray(3000)
            val count = contentResolver.openInputStream(uri)!!.bufferedReader().use { it.read(buffer) }
            result.success(String(buffer, 0, maxOf(count, 0)))
        } catch (e: Exception) {
            result.error("FILE", "Could not read that file", null)
        }
    }

    override fun onDestroy() {
        generationJob?.cancel()
        scope.cancel()
        super.onDestroy()
    }
}
