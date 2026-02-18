import 'package:fastlane_ci_cd/firebase_options.dart';
import 'package:fastlane_ci_cd/main.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

/// Integration test that verifies the full counter flow
/// (multiple taps and that the UI updates correctly).
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  });

  testWidgets('Full counter flow: tap 5 times and verify final count', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    const int taps = 5;
    for (int i = 0; i < taps; i++) {
      await tester.tap(find.byIcon(Icons.add));
      await tester.pump();
    }
    await tester.pumpAndSettle();

    expect(find.text('$taps'), findsOneWidget);
  });
}
