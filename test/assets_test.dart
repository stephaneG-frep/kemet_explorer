import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Les images référencées existent et pèsent moins de 1 Mo', () {
    final pattern = RegExp(r'''assets/images/[^'"]+''');
    final paths = Directory('lib')
        .listSync(recursive: true)
        .whereType<File>()
        .where((f) => f.path.endsWith('.dart'))
        .expand((f) => pattern.allMatches(f.readAsStringSync()))
        .map((m) => m[0]!)
        .toSet();

    expect(paths, isNotEmpty);
    for (final path in paths) {
      final file = File(path);
      expect(file.existsSync(), isTrue, reason: '$path est absent');
      expect(file.lengthSync(), lessThan(1000000), reason: '$path trop lourd');
    }
  });
}
