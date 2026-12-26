import 'package:flutter/services.dart';
import 'engine.dart';

/// Dart side of the llama.cpp bridge. Kotlin side: see LLAMA_SETUP.txt.
class ChannelEngine implements AiEngine {
  static const _method = MethodChannel('nexus/ai');
  static const _tokens = EventChannel('nexus/ai/tokens');
  bool _ready = false;

  Future<void> init() async {
    try {
      _ready = await _method.invokeMethod<bool>('ready') ?? false;
    } on MissingPluginException {
      _ready = false; // Kotlin bridge not added yet
    }
  }

  @override
  bool get isReady => _ready;
  @override
  String get status => 'AI model not connected. Follow LLAMA_SETUP.txt. '
      'Messages are saved, but no reply is generated.';
  @override
  Stream<String> generate(List<Map<String, String>> context) {
    final prompt =
        context.map((m) => '${m['role']}: ${m['content']}').join('\n');
    return _tokens.receiveBroadcastStream(prompt).cast<String>();
  }
}
