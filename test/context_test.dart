import 'package:flutter_test/flutter_test.dart';
import 'package:medha/engine.dart';

void main() {
  test('keeps newest messages within budget', () {
    final out = buildContext([
      {'role': 'user', 'content': 'a' * 10},
      {'role': 'assistant', 'content': 'b' * 5},
      {'role': 'user', 'content': 'c' * 5},
    ], maxChars: 10);
    expect(out.map((m) => m['content']), ['bbbbb', 'ccccc']);
  });
}
