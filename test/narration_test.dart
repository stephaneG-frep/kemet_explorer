import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kemet_explorer/screens/detail_screen.dart';

void main() {
  testWidgets('La lecture s’arrête au bouton et en quittant la fiche', (
    tester,
  ) async {
    final calls = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('flutter_tts'),
      (call) async {
        calls.add(call.method);
        return 1;
      },
    );
    await tester.pumpWidget(
      const MaterialApp(
        home: DetailScreen(title: 'Râ', subtitle: 'Dieu', description: 'Texte'),
      ),
    );

    await tester.tap(find.byTooltip('Écouter la fiche'));
    await tester.pumpAndSettle();
    expect(calls, contains('speak'));
    expect(calls, isNot(contains('stop')));

    await tester.tap(find.byTooltip('Arrêter la lecture'));
    await tester.pumpAndSettle();
    expect(calls.where((c) => c == 'stop').length, 1);

    await tester.tap(find.byTooltip('Écouter la fiche'));
    await tester.pumpAndSettle();
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pumpAndSettle();
    expect(calls.where((c) => c == 'stop').length, 2);
  });
}
