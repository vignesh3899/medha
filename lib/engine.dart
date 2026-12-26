/// Seam for the llama.cpp bridge. Not implemented yet: no fake replies.
abstract class AiEngine {
  bool get isReady;
  String get status;
  Stream<String> generate(List<Map<String, String>> context);
}

class UnavailableEngine implements AiEngine {
  @override
  bool get isReady => false;
  @override
  String get status => 'AI model not connected in this build. '
      'Messages are saved, but no reply is generated.';
  @override
  Stream<String> generate(List<Map<String, String>> context) =>
      Stream.error(StateError(status));
}

/// Keeps the newest messages that fit. Characters are a rough token proxy.
List<Map<String, String>> buildContext(List<Map<String, Object?>> history,
    {int maxChars = 4000}) {
  final out = <Map<String, String>>[];
  var used = 0;
  for (final m in history.reversed) {
    final text = m['content'] as String;
    if (used + text.length > maxChars && out.isNotEmpty) break;
    used += text.length;
    out.insert(0, {'role': m['role'] as String, 'content': text});
  }
  return out;
}
