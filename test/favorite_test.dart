import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kemet_explorer/screens/detail_screen.dart';
import 'package:kemet_explorer/screens/pharaohs_screen.dart';

void main() {
  testWidgets('Le cœur de la fiche suit chaque appui', (tester) async {
    final favorites = <String>{};
    Finder heart(IconData icon) => find.descendant(
      of: find.byType(DetailScreen),
      matching: find.byIcon(icon),
    );

    await tester.pumpWidget(
      MaterialApp(
        home: PharaohsScreen(
          favorites: favorites,
          onToggleFavorite: (id) async {
            if (!favorites.remove(id)) favorites.add(id);
          },
        ),
      ),
    );
    await tester.tap(find.text('Narmer'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    await tester.tap(heart(Icons.favorite_border));
    await tester.pump();
    expect(favorites, {'narmer'});
    expect(heart(Icons.favorite), findsOneWidget);

    await tester.tap(heart(Icons.favorite));
    await tester.pump();
    expect(favorites, isEmpty);
    expect(heart(Icons.favorite_border), findsOneWidget);
  });
}
