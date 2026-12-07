import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:maintenancemanager/app.dart';
import 'package:maintenancemanager/tabs/information_tabs.dart';
import 'package:maintenancemanager/widgets/privacy_kit.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('PrivacyTab renders privacy policy and warranty heading', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: PrivacyTab())),
    );

    expect(find.text('Privacy Policy and Warranty'), findsOneWidget);
  });

  testWidgets('Top tab bar displays privacy tab with PrivacyTab widget', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaintenanceManagerApp());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    final privacyTabFinder = find.widgetWithText(Tab, 'Privacy');
    expect(privacyTabFinder, findsOneWidget);

    await tester.ensureVisible(privacyTabFinder);
    await tester.tap(privacyTabFinder);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.byType(PrivacyTab), findsOneWidget);
    expect(find.text('Privacy Policy and Warranty'), findsOneWidget);
  });

  testWidgets('InformationTabs displays Contact and Submissions tabs', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: InformationTabs())),
    );

    expect(find.widgetWithText(Tab, 'Contact'), findsOneWidget);
    expect(find.widgetWithText(Tab, 'Submissions'), findsOneWidget);
    expect(find.widgetWithText(Tab, 'Privacy'), findsNothing);
  });

  testWidgets('PrivacyTab uses theme colors and avoids washed out text in dark mode', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData.dark(),
        home: const Scaffold(body: PrivacyTab()),
      ),
    );

    final titleText = tester.widget<Text>(
      find.text('Privacy Policy and Warranty'),
    );
    expect(titleText.style?.color, isNotNull);
    expect(titleText.style!.color!.computeLuminance(), greaterThan(0.5));
  });

  test('fetchProjects falls back to bundled asset when remote request fails', () async {
    const csvContent = '''developer,app_name,package_name,build_date
"Stefan Ronnkvist","Maintenance Manager",com.stefanronnkvist.maintenancemanager,12/07/2026
''';
    final mockBundle = _TestAssetBundle({
      projectsCsvAssetPath: csvContent,
    });

    final mockClient = MockClient((request) async {
      throw Exception('CORS or Network error');
    });

    final projects = await fetchProjects(
      client: mockClient,
      bundle: mockBundle,
    );

    expect(projects, isNotEmpty);
    expect(projects.first.appName, equals('Maintenance Manager'));
    expect(projects.first.packageName, equals('com.stefanronnkvist.maintenancemanager'));
  });
}

class _TestAssetBundle extends CachingAssetBundle {
  _TestAssetBundle(this._assets);

  final Map<String, String> _assets;

  @override
  Future<ByteData> load(String key) async {
    final content = _assets[key];
    if (content != null) {
      final bytes = Uint8List.fromList(utf8.encode(content));
      return ByteData.sublistView(bytes);
    }
    throw Exception('Asset not found: $key');
  }
}
