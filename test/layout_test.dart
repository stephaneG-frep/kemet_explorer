import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kemet_explorer/screens/chatbot_screen.dart';
import 'package:kemet_explorer/screens/home_screen.dart';
import 'package:kemet_explorer/screens/quiz_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Vérifie qu'aucun contenu ne déborde (Flutter lève alors une exception).
void main() {
  setUpAll(() async {
    // La police de test par défaut est trop large pour mesurer des textes.
    final root = Platform.environment['FLUTTER_ROOT']!;
    final font = File(
      '$root/bin/cache/artifacts/material_fonts/Roboto-Regular.ttf',
    ).readAsBytesSync();
    final loader = FontLoader('Roboto')
      ..addFont(Future.value(ByteData.sublistView(font)));
    await loader.load();
  });

  const screens = <String, Widget>{
    'accueil': HomeScreen(),
    'quiz': QuizScreen(),
    'chatbot': ChatbotScreen(),
  };
  const layouts = {
    'petit écran': (Size(360, 640), 1.0, 0.0),
    'petit écran et clavier': (Size(360, 640), 1.0, 280.0),
    'paysage': (Size(640, 360), 1.0, 0.0),
    'texte agrandi': (Size(360, 640), 2.0, 0.0),
    'page entière, texte agrandi': (Size(360, 4000), 2.0, 0.0),
  };

  for (final screen in screens.entries) {
    for (final layout in layouts.entries) {
      testWidgets('${screen.key}: ${layout.key}', (tester) async {
        SharedPreferences.setMockInitialValues({});
        FlutterSecureStorage.setMockInitialValues({});
        final (size, textScale, keyboard) = layout.value;
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1;
        tester.view.viewInsets = FakeViewPadding(bottom: keyboard);
        tester.platformDispatcher.textScaleFactorTestValue = textScale;
        addTearDown(tester.view.reset);
        addTearDown(tester.platformDispatcher.clearAllTestValues);

        await tester.pumpWidget(
          MaterialApp(
            theme: ThemeData(fontFamily: 'Roboto'),
            home: screen.value,
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(seconds: 1));
        expect(tester.takeException(), isNull);
      });
    }
  }
}
