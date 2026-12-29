import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kemet_explorer/data/image_credits.dart';
import 'package:kemet_explorer/data/pharaohs_data.dart';
import 'package:kemet_explorer/screens/detail_screen.dart';

void main() {
  test('chaque photo de Commons a son crédit, et une seule fiche', () {
    final photos = Directory('assets/images')
        .listSync()
        .map((f) => 'assets/images/${f.uri.pathSegments.last}')
        .where((p) => p.contains('/pharaon_'))
        .toSet();
    expect(photos, imageCredits.keys.toSet());
    for (final photo in photos) {
      expect(
        pharaohsData.where((p) => p.imagePath == photo),
        hasLength(1),
        reason: photo,
      );
    }
    for (final credit in imageCredits.values) {
      expect(credit.author, isNotEmpty);
      if (credit.license.startsWith('CC BY')) {
        expect(credit.licenseUrl, isNotNull, reason: credit.pageUrl);
        expect(credit.author, isNot('Auteur inconnu'), reason: credit.pageUrl);
      }
    }
  });

  testWidgets('la fiche affiche le crédit de la photo', (tester) async {
    final entry = imageCredits.entries.first;
    await tester.pumpWidget(
      MaterialApp(
        home: DetailScreen(
          title: 'Test',
          subtitle: 'Test',
          description: 'Test',
          imagePath: entry.key,
        ),
      ),
    );
    expect(find.textContaining(entry.value.author), findsOneWidget);
    expect(find.text('Licence: ${entry.value.license}'), findsOneWidget);
  });
}
