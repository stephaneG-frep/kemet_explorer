import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kemet_explorer/screens/favorites_screen.dart';
import 'package:kemet_explorer/widgets/info_card.dart';

void main() {
  testWidgets('La page liste les favoris et suit leur retrait', (tester) async {
    final favorites = {'ra', 'narmer'};
    await tester.pumpWidget(
      MaterialApp(
        home: FavoritesScreen(
          favorites: favorites,
          onToggleFavorite: (id) async {
            if (!favorites.remove(id)) favorites.add(id);
          },
        ),
      ),
    );
    expect(find.widgetWithText(InfoCard, 'Râ'), findsOneWidget);
    expect(find.byType(InfoCard), findsNWidgets(2));

    await tester.tap(find.text('Narmer'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.byTooltip('Retirer des favoris'));
    await tester.pump();
    await tester.pageBack();
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(find.widgetWithText(InfoCard, 'Narmer'), findsNothing);
    expect(find.widgetWithText(InfoCard, 'Râ'), findsOneWidget);
  });

  testWidgets('Sans favori, la page explique quoi faire', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: FavoritesScreen(
          favorites: const {},
          onToggleFavorite: (_) async {},
        ),
      ),
    );
    expect(find.text('Aucun favori pour le moment'), findsOneWidget);
  });
}
