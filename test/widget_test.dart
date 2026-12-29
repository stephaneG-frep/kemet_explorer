import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kemet_explorer/app.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Le premier démarrage affiche l’onboarding', (tester) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(const KemetExplorerApp());
    await tester.pumpAndSettle();

    expect(find.text('Kemet Explorer'), findsOneWidget);
    expect(find.text('Bienvenue dans Kemet Explorer'), findsOneWidget);
    // Sans vidéo d'intro (réservée à Android et iOS).
  }, variant: TargetPlatformVariant.only(TargetPlatform.linux));
}
