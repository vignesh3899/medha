
package com.example.nexus_ai

import android.Manifest
import android.app.*
import android.content.*
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.provider.CalendarContract
import android.provider.DocumentsContract
import com.tom_roush.pdfbox.android.PDFBoxResourceLoader
import com.tom_roush.pdfbox.pdmodel.PDDocument
import com.tom_roush.pdfbox.text.PDFTextStripper
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.io.File
import kotlin.concurrent.thread

class Tools(private val activity: Activity) {

    private var pending: MethodChannel.Result? = null
    private var query = ""

    private var pendingCalendarResult: MethodChannel.Result? = null
    private var pendingCalendarEvent: CalendarEvent? = null

    private data class CalendarEvent(
        val title: String,
        val startMillis: Long,
        val endMillis: Long,
        val allDay: Boolean
    )

    fun handle(call: MethodCall, result: MethodChannel.Result) {
        try {
            when (call.method) {

                "calendar" -> open(
                    Intent(Intent.ACTION_INSERT)
                        .setData(CalendarContract.Events.CONTENT_URI)
                        .putExtra(
                            CalendarContract.Events.TITLE,
                            call.arguments as String
                        ),
                    result
                )

                "createEvent" -> {
                    val title = call.argument<String>("title")?.trim()
                    val start = call.argument<Number>("startMillis")?.toLong()
                    val end = call.argument<Number>("endMillis")?.toLong()
                    val allDay = call.argument<Boolean>("allDay") ?: false

                    if (
                        title.isNullOrBlank() ||
                        start == null ||
                        end == null ||
                        end <= start
                    ) {
                        result.error(
                            "INVALID_EVENT",
                            "Invalid calendar event details",
                            null
                        )
                    } else {
                        val event = CalendarEvent(
                            title = title,
                            startMillis = start,
                            endMillis = end,
                            allDay = allDay
                        )

                        // Both READ and WRITE permissions are required.
                        val hasReadPermission =
                            activity.checkSelfPermission(
                                Manifest.permission.READ_CALENDAR
                            ) == PackageManager.PERMISSION_GRANTED

                        val hasWritePermission =
                            activity.checkSelfPermission(
                                Manifest.permission.WRITE_CALENDAR
                            ) == PackageManager.PERMISSION_GRANTED

                        if (hasReadPermission && hasWritePermission) {
                            insertCalendarEvent(event, result)
                        } else {
                            if (pendingCalendarResult != null) {
                                result.error(
                                    "REQUEST_IN_PROGRESS",
                                    "Another calendar permission request is already pending",
                                    null
                                )
                            } else {
                                pendingCalendarEvent = event
                                pendingCalendarResult = result

                                activity.requestPermissions(
                                    arrayOf(
                                        Manifest.permission.READ_CALENDAR,
                                        Manifest.permission.WRITE_CALENDAR
                                    ),
                                    3
                                )
                            }
                        }
                    }
                }

                "openEvent" -> open(
                    Intent(
                        Intent.ACTION_VIEW,
                        ContentUris.withAppendedId(
                            CalendarContract.Events.CONTENT_URI,
                            (call.arguments as Number).toLong()
                        )
                    ),
                    result
                )

                "events" -> {
                    if (
                        activity.checkSelfPermission(
                            Manifest.permission.READ_CALENDAR
                        ) == PackageManager.PERMISSION_GRANTED
                    ) {
                        events(result)
                    } else {
                        pending?.success(null)
                        pending = result

                        activity.requestPermissions(
                            arrayOf(Manifest.permission.READ_CALENDAR),
                            1
                        )
                    }
                }

                "remind" -> {
                    if (
                        Build.VERSION.SDK_INT >= 33 &&
                        activity.checkSelfPermission(
                            Manifest.permission.POST_NOTIFICATIONS
                        ) != PackageManager.PERMISSION_GRANTED
                    ) {
                        activity.requestPermissions(
                            arrayOf(Manifest.permission.POST_NOTIFICATIONS),
                            2
                        )

                        return result.error(
                            "PERMISSION",
                            "Allow notifications, then set the reminder again",
                            null
                        )
                    }

                    val id = call.argument<Int>("id")!!

                    val intent = Intent(
                        activity,
                        ReminderReceiver::class.java
                    )
                        .putExtra("id", id)
                        .putExtra("title", call.argument<String>("title"))

                    activity.getSystemService(AlarmManager::class.java)
                        .setAndAllowWhileIdle(
                            AlarmManager.RTC_WAKEUP,
                            call.argument<Number>("at")!!.toLong(),
                            PendingIntent.getBroadcast(
                                activity,
                                id,
                                intent,
                                PendingIntent.FLAG_UPDATE_CURRENT or
                                    PendingIntent.FLAG_IMMUTABLE
                            )
                        )

                    result.success(null)
                }

                "pickText" -> pick(
                    Intent(Intent.ACTION_OPEN_DOCUMENT)
                        .addCategory(Intent.CATEGORY_OPENABLE)
                        .setType("*/*")
                        .putExtra(
                            Intent.EXTRA_MIME_TYPES,
                            arrayOf("text/*", "application/pdf")
                        ),
                    41,
                    result
                )

                "searchFolder" -> {
                    query = call.arguments as String

                    pick(
                        Intent(Intent.ACTION_OPEN_DOCUMENT_TREE),
                        42,
                        result
                    )
                }

                "info" -> {
                    val memory = ActivityManager.MemoryInfo()

                    activity.getSystemService(ActivityManager::class.java)
                        .getMemoryInfo(memory)

                    val model = File(
                        activity.getExternalFilesDir("models"),
                        "Qwen3-1.7B-Q4_K_M.gguf"
                    )

                    result.success(
                        "Device: ${Build.MODEL}\n" +
                            "Android: ${Build.VERSION.RELEASE}\n" +
                            "Free RAM: ${memory.availMem shr 20} MB of ${memory.totalMem shr 20} MB\n" +
                            "Model file: ${model.length() shr 20} MB\n" +
                            "CPU cores: ${Runtime.getRuntime().availableProcessors()}"
                    )
                }

                else -> result.notImplemented()
            }
        } catch (e: Exception) {
            result.error(
                "TOOL",
                e.message ?: "Could not do that",
                null
            )
        }
    }

    private fun open(
        intent: Intent,
        result: MethodChannel.Result
    ) {
        activity.startActivity(intent)
        result.success(null)
    }

    private fun pick(
        intent: Intent,
        code: Int,
        result: MethodChannel.Result
    ) {
        pending?.success(null)
        pending = result
        activity.startActivityForResult(intent, code)
    }

    fun onPermission(code: Int, grants: IntArray) {

        // Calendar read and write permissions.
        if (code == 3) {
            val result = pendingCalendarResult ?: return
            val event = pendingCalendarEvent

            pendingCalendarResult = null
            pendingCalendarEvent = null

            if (
                grants.size >= 2 &&
                grants.all {
                    it == PackageManager.PERMISSION_GRANTED
                } &&
                event != null
            ) {
                insertCalendarEvent(event, result)
            } else {
                result.error(
                    "PERMISSION",
                    "Both calendar read and write permissions are required",
                    null
                )
            }

            return
        }

        // Calendar read permission.
        if (code != 1) return

        val result = pending ?: return
        pending = null

        if (grants.firstOrNull() == PackageManager.PERMISSION_GRANTED) {
            events(result)
        } else {
            result.error(
                "PERMISSION",
                "Calendar permission denied",
                null
            )
        }
    }

    private fun insertCalendarEvent(
        event: CalendarEvent,
        result: MethodChannel.Result
    ) {
        try {
            val projection = arrayOf(
                CalendarContract.Calendars._ID
            )

            val selection =
                "${CalendarContract.Calendars.CALENDAR_ACCESS_LEVEL} >= ? AND " +
                    "${CalendarContract.Calendars.VISIBLE} = 1"

            val args = arrayOf(
                CalendarContract.Calendars.CAL_ACCESS_CONTRIBUTOR.toString()
            )

            val calendarId = activity.contentResolver.query(
                CalendarContract.Calendars.CONTENT_URI,
                projection,
                selection,
                args,
                null
            )?.use { cursor ->
                if (cursor.moveToFirst()) {
                    cursor.getLong(0)
                } else {
                    null
                }
            }

            if (calendarId == null) {
                result.error(
                    "NO_CALENDAR",
                    "No writable calendar is available",
                    null
                )
                return
            }

            val values = ContentValues().apply {
                put(CalendarContract.Events.CALENDAR_ID, calendarId)
                put(CalendarContract.Events.TITLE, event.title)
                put(CalendarContract.Events.DTSTART, event.startMillis)
                put(CalendarContract.Events.DTEND, event.endMillis)
                put(
                    CalendarContract.Events.ALL_DAY,
                    if (event.allDay) 1 else 0
                )
                put(
                    CalendarContract.Events.EVENT_TIMEZONE,
                    if (event.allDay) {
                        "UTC"
                    } else {
                        java.util.TimeZone.getDefault().id
                    }
                )
            }

            val uri = activity.contentResolver.insert(
                CalendarContract.Events.CONTENT_URI,
                values
            )

            if (uri == null) {
                result.error(
                    "INSERT_FAILED",
                    "Could not save calendar event",
                    null
                )
            } else {
                result.success(ContentUris.parseId(uri))
            }

        } catch (e: Exception) {
            result.error(
                "CALENDAR_ERROR",
                e.message ?: "Calendar insertion failed",
                null
            )
        }
    }

    private fun events(result: MethodChannel.Result) {
        val now = System.currentTimeMillis()
        val uri = CalendarContract.Instances.CONTENT_URI.buildUpon()

        ContentUris.appendId(uri, now)
        ContentUris.appendId(uri, now + 7 * 86_400_000L)

        val rows = mutableListOf<Map<String, Any?>>()

        activity.contentResolver.query(
            uri.build(),
            arrayOf("event_id", "title", "begin"),
            null,
            null,
            "begin"
        )?.use {
            while (it.moveToNext()) {
                rows.add(
                    mapOf(
                        "id" to it.getLong(0),
                        "title" to it.getString(1),
                        "at" to it.getLong(2)
                    )
                )
            }
        }

        result.success(rows)
    }

    fun onResult(
        code: Int,
        status: Int,
        data: Intent?
    ) {
        if (code != 41 && code != 42) return

        val result = pending ?: return
        pending = null

        val uri = data?.data

        if (status != Activity.RESULT_OK || uri == null) {
            return result.success(null)
        }

        thread {
            try {
                val value: Any =
                    if (code == 41) mapOf("name" to nameOf(uri), "text" to read(uri)) else search(uri)

                activity.runOnUiThread {
                    result.success(value)
                }
            } catch (e: Throwable) {
                activity.runOnUiThread {
                    result.error(
                        "FILE",
                        "Could not read that",
                        null
                    )
                }
            }
        }
    }

    private fun nameOf(uri: Uri): String =
        activity.contentResolver.query(uri, arrayOf("_display_name"), null, null, null)?.use {
            if (it.moveToFirst()) it.getString(0) else null
        } ?: "file"

    private fun read(uri: Uri): String {
        val resolver = activity.contentResolver

        if (resolver.getType(uri) == "application/pdf") {
            PDFBoxResourceLoader.init(activity.applicationContext)

            return resolver.openInputStream(uri)!!.use { stream ->
                PDDocument.load(stream).use { doc ->
                    PDFTextStripper().getText(doc).take(6000)
                        .ifBlank {
                            "(No text found. This may be a scanned PDF.)"
                        }
                }
            }
        }

        val buffer = CharArray(6000)

        val count = resolver.openInputStream(uri)!!
            .bufferedReader()
            .use { it.read(buffer) }

        return String(buffer, 0, maxOf(count, 0))
    }

    private fun contains(
        uri: Uri,
        type: String
    ): Boolean = try {
        val resolver = activity.contentResolver

        if (type == "application/pdf") {
            PDFBoxResourceLoader.init(activity.applicationContext)

            resolver.openInputStream(uri)!!.use { stream ->
                PDDocument.load(stream).use {
                    PDFTextStripper().getText(it).contains(query, true)
                }
            }
        } else if (type.startsWith("text/")) {
            resolver.openInputStream(uri)!!
                .bufferedReader()
                .useLines { lines ->
                    lines.any { it.contains(query, true) }
                }
        } else {
            false
        }
    } catch (e: Throwable) {
        false
    }

    // Names, plus contents of text and PDF files under 5 MB.
    // 8 levels, 100 matches.
    private fun search(tree: Uri): List<String> {
        val found = mutableListOf<String>()

        fun walk(
            id: String,
            path: String,
            depth: Int
        ) {
            val children =
                DocumentsContract.buildChildDocumentsUriUsingTree(
                    tree,
                    id
                )

            activity.contentResolver.query(
                children,
                arrayOf(
                    "document_id",
                    "_display_name",
                    "mime_type",
                    "_size"
                ),
                null,
                null,
                null
            )?.use {
                while (it.moveToNext() && found.size < 100) {
                    val name = it.getString(1) ?: continue

                    if (
                        it.getString(2) ==
                        DocumentsContract.Document.MIME_TYPE_DIR
                    ) {
                        if (depth < 8) {
                            walk(
                                it.getString(0),
                                "$path$name/",
                                depth + 1
                            )
                        }
                    } else if (
                        name.contains(query, ignoreCase = true) ||
                        (
                            query.isNotEmpty() &&
                            it.getLong(3) < 5_000_000 &&
                            contains(
                                DocumentsContract.buildDocumentUriUsingTree(
                                    tree,
                                    it.getString(0)
                                ),
                                it.getString(2) ?: ""
                            )
                        )
                    ) {
                        found.add(path + name)
                    }
                }
            }
        }

        walk(
            DocumentsContract.getTreeDocumentId(tree),
            "",
            1
        )

        return found
    }
}

class ReminderReceiver : BroadcastReceiver() {

    override fun onReceive(
        context: Context,
        intent: Intent
    ) {
        val manager =
            context.getSystemService(NotificationManager::class.java)

        manager.createNotificationChannel(
            NotificationChannel(
                "reminders",
                "Reminders",
                NotificationManager.IMPORTANCE_HIGH
            )
        )

        manager.notify(
            intent.getIntExtra("id", 0),
            Notification.Builder(context, "reminders")
                .setSmallIcon(context.applicationInfo.icon)
                .setContentTitle("MEDHA reminder")
                .setContentText(intent.getStringExtra("title"))
                .setAutoCancel(true)
                .build()
        )
    }
}
