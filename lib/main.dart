import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'widgets/privacy_kit.dart';

/// Flutter entry point: create the app widget tree and hand it to the framework.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await PrivacyKit.captureBootVariables();
  unawaited(PrivacyKit.reportAppData());
  runApp(const MaintenanceManagerApp());
}
