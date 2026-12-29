import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kemet_explorer/data/quiz_data.dart';
import 'package:kemet_explorer/screens/quiz_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Quitter le quiz juste après une réponse ne plante pas', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const MaterialApp(home: QuizScreen()));
    await tester.pump();

    await tester.tap(find.byType(OutlinedButton).first);
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump(const Duration(seconds: 1));

    expect(tester.takeException(), isNull);
  });

  test('Chaque question est unique et sa réponse existe', () {
    final questions = quizData.map((q) => q.question).toList();
    expect(questions.toSet().length, questions.length);
    for (final q in quizData) {
      expect(q.correctIndex, inInclusiveRange(0, q.options.length - 1));
    }
  });
}
