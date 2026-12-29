import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kemet_explorer/screens/chatbot_settings_screen.dart';
import 'package:kemet_explorer/services/chat_config_repository.dart';
import 'package:kemet_explorer/services/chatbot_service.dart';

void main() {
  for (final provider in ChatProvider.values) {
    testWidgets('réglages de ${provider.name} sur petit écran', (tester) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          home: ChatbotSettingsScreen(
            repository: ChatConfigRepository(),
            provider: provider,
            configs: {
              provider: ChatProviderConfig(
                model: provider.model,
                endpoint: provider.endpoint,
              ),
            },
            onSaved: (_, _) {},
          ),
        ),
      );
      expect(tester.takeException(), isNull);
      expect(find.text(provider.label), findsOneWidget);
      final online =
          provider != ChatProvider.local && provider != ChatProvider.custom;
      expect(
        find.text('Obtenir une clé API'),
        online ? findsOneWidget : findsNothing,
      );
    });
  }
}
