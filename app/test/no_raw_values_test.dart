import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Widget code must read values from tokens. Only the generated file may hold
/// raw colours.
void main() {
  test('lib/ has no raw colours outside tokens.g.dart', () {
    final banned = <RegExp, String>{
      RegExp(r'Color\(0x'): 'Color(0x…) literal',
      RegExp(r'''['"]#[0-9a-fA-F]{3,8}['"]'''): 'hex colour string',
      RegExp(r'\bColors\.'): 'Colors.* constant',
      RegExp(r'Color\.fromARGB|Color\.fromRGBO'): 'Color.fromARGB/fromRGBO',
    };
    final problems = <String>[];
    final files = Directory('lib')
        .listSync(recursive: true)
        .whereType<File>()
        .where((f) => f.path.endsWith('.dart') && !f.path.endsWith('.g.dart'));
    for (final file in files) {
      final lines = file.readAsLinesSync();
      for (var i = 0; i < lines.length; i++) {
        for (final entry in banned.entries) {
          if (entry.key.hasMatch(lines[i])) {
            problems.add('${file.path}:${i + 1}  ${entry.value}: ${lines[i].trim()}');
          }
        }
      }
    }
    expect(problems, isEmpty, reason: 'Use context.tokens instead:\n${problems.join('\n')}');
  });
}
