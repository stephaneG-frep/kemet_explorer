import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kemet_explorer/app.dart';
import 'package:kemet_explorer/screens/launch_video_screen.dart';
import 'package:kemet_explorer/screens/onboarding_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Une interruption ne relance pas la vidéo d’intro', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(const KemetExplorerApp());
    expect(find.byType(LaunchVideoScreen), findsOneWidget);

    // Dépasse le délai maximal de l'intro (20 s).
    await tester.pump(const Duration(seconds: 21));
    await tester.pumpAndSettle();
    expect(find.byType(OnboardingScreen), findsOneWidget);

    for (final state in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    await tester.pump();

    expect(find.byType(LaunchVideoScreen), findsNothing);
    expect(find.byType(OnboardingScreen), findsOneWidget);
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));
}
