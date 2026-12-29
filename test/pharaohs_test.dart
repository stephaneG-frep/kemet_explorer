import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kemet_explorer/data/pharaohs_data.dart';
import 'package:kemet_explorer/screens/pharaohs_screen.dart';
import 'package:kemet_explorer/widgets/info_card.dart';

void main() {
  Future<void> pumpScreen(WidgetTester tester) async {
    // Écran très haut pour construire toute la liste.
    tester.view.physicalSize = const Size(1200, 30000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        home: PharaohsScreen(
          favorites: const {},
          onToggleFavorite: (_) async {},
        ),
      ),
    );
    await tester.pump();
  }

  List<String> names(WidgetTester tester) => tester
      .widgetList<InfoCard>(find.byType(InfoCard))
      .map((card) => card.title)
      .toList();

  testWidgets('Les pharaons suivent l’ordre chronologique', (tester) async {
    await pumpScreen(tester);
    final shown = names(tester);

    expect(shown.length, pharaohsData.length);
    expect(shown.first, 'Narmer');
    expect(shown.last, 'Cléopâtre VII');
    const expected = [
      'Narmer',
      'Den',
      'Khâsekhemoui',
      'Djéser',
      'Snéfrou',
      'Khéops',
      'Pépi Ier',
      'Montouhotep II',
      'Hatchepsout',
      'Akhenaton',
      'Toutânkhamon',
      'Ramsès II',
      'Ramsès III',
      'Taharqa',
      'Nectanébo II',
      'Cléopâtre VII',
    ];
    expect(shown.where(expected.contains).toList(), expected);
  });

  testWidgets('Le filtre par dynastie affiche les bons rois', (tester) async {
    await pumpScreen(tester);
    await tester.tap(find.widgetWithText(ChoiceChip, 'IIIe dynastie'));
    await tester.pump();
    expect(names(tester), ['Djéser', 'Sekhemkhet', 'Houni']);
  });

  test('Le début de règne correspond à la date indiquée dans la fiche', () {
    final reign = RegExp(r'^Règne.*?(\d{2,4})(?:-| à )\d{2,4}');
    for (final p in pharaohsData) {
      final match = p.facts.map(reign.firstMatch).nonNulls.firstOrNull;
      if (match == null) continue;
      expect(p.startYear, -int.parse(match[1]!), reason: p.name);
    }
  });
}
