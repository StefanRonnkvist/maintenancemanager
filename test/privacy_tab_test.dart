import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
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

  test('fetchPrivacyDocument parses remote single-source privacy text', () async {
    const remoteText = '''<title>Custom Privacy Policy</title>
<title>Projects</title><description>Custom projects explanation</description>
<title>Data Collection</title><description>We collect no data whatsoever.</description>
<title>Warranty</title><description>Provided strictly as is.</description>
''';

    final mockClient = MockClient((request) async {
      expect(request.url.toString(), equals(privacyTextUrl));
      return http.Response(remoteText, 200);
    });

    final doc = await fetchPrivacyDocument(client: mockClient);
    expect(doc.heading, equals('Custom Privacy Policy'));
    expect(doc.projectsTitle, equals('Projects'));
    expect(doc.projectsDescription, equals('Custom projects explanation'));
    expect(doc.sections.length, equals(2));
    expect(doc.sections[0].title, equals('Data Collection'));
    expect(doc.sections[0].description, equals('We collect no data whatsoever.'));
    expect(doc.sections[1].title, equals('Warranty'));
    expect(doc.sections[1].description, equals('Provided strictly as is.'));
  });

  test('fetchPrivacyDocument falls back to bundled asset when remote fails', () async {
    const bundledText = '''<title>Fallback Privacy Policy</title>
<title>Offline Section</title><description>Offline description from bundled copy.</description>
''';

    final mockBundle = _TestAssetBundle({
      privacyTextAssetPath: bundledText,
    });

    final mockClient = MockClient((request) async {
      throw Exception('Network unreachable');
    });

    final doc = await fetchPrivacyDocument(
      client: mockClient,
      bundle: mockBundle,
    );

    expect(doc.heading, equals('Fallback Privacy Policy'));
    expect(doc.sections.length, equals(1));
    expect(doc.sections[0].title, equals('Offline Section'));
    expect(doc.sections[0].description, equals('Offline description from bundled copy.'));
  });

  testWidgets('PrivacyTab renders updated text from single-source client', (
    tester,
  ) async {
    const remoteText = '''<title>Single Source Policy Title</title>
<title>Projects</title><description>Single source projects description</description>
<title>Remote Rule</title><description>Single source rule details.</description>
''';

    final mockClient = MockClient((request) async {
      if (request.url.toString() == privacyTextUrl) {
        return http.Response(remoteText, 200);
      }
      return http.Response('', 404);
    });

    final mockBundle = _TestAssetBundle({
      projectsCsvAssetPath: 'developer,app_name,package_name,build_date\n',
    });

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PrivacyTab(client: mockClient, bundle: mockBundle),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('Single Source Policy Title'), findsOneWidget);
    expect(find.text('Single source projects description'), findsOneWidget);
    expect(find.text('Remote Rule'), findsOneWidget);
    expect(find.text('Single source rule details.'), findsOneWidget);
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
