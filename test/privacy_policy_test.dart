import 'package:flutter_test/flutter_test.dart';
import 'package:maintenancemanager/app.dart';
import 'package:maintenancemanager/app/app_metadata.dart';
import 'package:maintenancemanager/widgets/privacy_policy_tab.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    // The shell restores tab order from device preferences after first paint.
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  group('Privacy Policy', () {
    test('policy text carries all sections', () {
      expect(privacyPolicySections.map((s) => s.$1).toList(), [
        'Information Collection',
        'Data Storage',
        'Third-Party Services',
        'Warranty Disclaimer',
        'Policy Changes',
      ]);
    });

    testWidgets('app bar button opens the dialog with app metadata', (
      tester,
    ) async {
      // A wide logical window so the tab bar and app bar actions both fit.
      tester.view.physicalSize = const Size(1297, 817);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const MaintenanceManagerApp());
      await tester.pumpAndSettle();

      expect(find.byTooltip('Privacy Policy'), findsOneWidget);
      await tester.tap(find.byTooltip('Privacy Policy'));
      await tester.pumpAndSettle();

      expect(find.text('Information Collection'), findsOneWidget);
      expect(find.text('Policy Changes'), findsOneWidget);
      expect(find.text('Programmer'), findsOneWidget);
      expect(find.text(appDeveloper), findsOneWidget);
      expect(find.text('Package name'), findsOneWidget);
      expect(find.text(appPackageName), findsOneWidget);
      expect(find.text('Version'), findsOneWidget);
      expect(find.text(appVersion), findsOneWidget);
      expect(find.text('Date updated'), findsOneWidget);
      expect(find.text(resolveBuildDate()), findsOneWidget);

      await tester.tap(find.byTooltip('Close and return to the app'));
      await tester.pumpAndSettle();
      expect(find.byTooltip('Close and return to the app'), findsNothing);
      expect(find.byTooltip('Privacy Policy'), findsOneWidget);
    });
  });
}
