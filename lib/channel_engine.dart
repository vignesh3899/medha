import 'package:flutter/services.dart';
import 'engine.dart';

/// Dart side of the llama.cpp bridge. Kotlin side: see LLAMA_SETUP.txt.
class ChannelEngine implements AiEngine {
  static const _method = MethodChannel('nexus/ai');
  static const _tokens = EventChannel('nexus/ai/tokens');
  bool _ready = false;
  String? _problem = 'Loading the AI model…';

  Future<void> init() async {
    try {
      _ready = await _method.invokeMethod<bool>('ready') ?? false;
      _problem = null;
    } on MissingPluginException {
      _problem = 'AI bridge missing in this build.';
    } on PlatformException catch (e) {
      _problem = 'Model not loaded: ${e.message}';
    }
  }

  @override
  bool get isReady => _ready;
  @override
  String get status => _problem ?? 'AI model not connected.';
  @override
  Stream<String> generate(List<Map<String, String>> context) {
    final prompt =
        context.map((m) => '${m['role']}: ${m['content']}').join('\n');
    return _tokens.receiveBroadcastStream(prompt).cast<String>();
  }
}
