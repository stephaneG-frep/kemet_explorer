import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kemet_explorer/screens/cartouches_screen.dart';
import 'package:kemet_explorer/widgets/relax_background.dart';

void main() {
  String signs(String name) =>
      cartouchesData.singleWhere((c) => c.name == name).hieroglyphs;

  test('les noms solaires commencent par le disque de Rê', () {
    for (final c in cartouchesData.where((c) => c.kind == 'Nom de trône')) {
      expect(c.hieroglyphs, anyOf(startsWith('𓇳'), startsWith('𓁚')));
    }
    expect(signs('Toutânkhamon'), '𓇳𓆣𓏥𓎟');
    expect(signs('Thoutmôsis III'), '𓇳𓏠𓆣');
  });

  test('Narmer et Djéser sont dans un serekh', () {
    expect(cartouchesData.where((c) => c.isSerekh).map((c) => c.name), [
      'Narmer',
      'Djéser',
    ]);
  });

  testWidgets('l’écran des cartouches s’affiche', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: CartouchesScreen()));
    expect(find.text('Nom d’Horus: Narmer'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  for (final brightness in Brightness.values) {
    testWidgets('le fond d’accueil suit le thème $brightness', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(brightness: brightness),
          home: const RelaxBackground(),
        ),
      );
      final box = tester.widget<Container>(find.byType(Container));
      final gradient = (box.decoration! as BoxDecoration).gradient!;
      for (final color in gradient.colors) {
        expect(ThemeData.estimateBrightnessForColor(color), brightness);
      }
    });
  }
}
