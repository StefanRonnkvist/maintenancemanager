import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'services/app_data_reporter.dart';

/// Flutter entry point: create the app widget tree and hand it to the framework.
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  unawaited(postAppData()); // best-effort, never blocks startup
  runApp(const MaintenanceManagerApp());
}
