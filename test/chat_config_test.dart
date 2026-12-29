import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kemet_explorer/screens/chatbot_screen.dart';
import 'package:kemet_explorer/services/chat_config_repository.dart';
import 'package:kemet_explorer/services/chatbot_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const prefsKey = 'chat_provider_configs_json';

  test('Une ancienne clé en clair passe dans le stockage sécurisé', () async {
    FlutterSecureStorage.setMockInitialValues({});
    SharedPreferences.setMockInitialValues({
      'chat_provider_key': 'anthropic',
      prefsKey: jsonEncode({
        'anthropic': {
          'apiKey': 'cle-secrete',
          'model': 'claude-3-5-sonnet-latest',
          'endpoint': '',
        },
      }),
    });

    final (provider, configs) = await ChatConfigRepository().load();
    expect(provider, ChatProvider.anthropic);
    expect(configs[provider]!.apiKey, 'cle-secrete');
    expect(configs[provider]!.model, 'claude-opus-5-6');

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString(prefsKey), isNot(contains('cle-secrete')));

    // La clé est retrouvée au chargement suivant.
    final (_, reloaded) = await ChatConfigRepository().load();
    expect(reloaded[provider]!.apiKey, 'cle-secrete');
  });

  testWidgets('La clé saisie est masquée et jamais stockée en clair', (
    tester,
  ) async {
    FlutterSecureStorage.setMockInitialValues({});
    SharedPreferences.setMockInitialValues({'chat_provider_key': 'openai'});
    await tester.pumpWidget(const MaterialApp(home: ChatbotScreen()));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Réglages du chatbot'));
    await tester.pumpAndSettle();
    final keyField = find.widgetWithText(TextField, 'Clé API');
    expect(tester.widget<TextField>(keyField).obscureText, isTrue);

    await tester.enterText(keyField, 'cle-secrete');
    await tester.tap(find.text('Enregistrer'));
    await tester.pumpAndSettle();

    expect(find.byType(ChatbotScreen), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString(prefsKey), isNot(contains('cle-secrete')));
    expect(
      await const FlutterSecureStorage().read(key: 'chat_api_key_openai'),
      'cle-secrete',
    );
  });

  testWidgets('Une erreur s’affiche dans la conversation', (tester) async {
    FlutterSecureStorage.setMockInitialValues({});
    SharedPreferences.setMockInitialValues({'chat_provider_key': 'openai'});
    await tester.pumpWidget(const MaterialApp(home: ChatbotScreen()));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Qui est Râ ?');
    await tester.tap(find.byIcon(Icons.send_rounded));
    await tester.pumpAndSettle();
    expect(find.textContaining('Aucune clé API pour OpenAI'), findsOneWidget);
  });
}
