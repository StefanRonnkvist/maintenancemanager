import 'package:http/http.dart' as http;

import '../app/app_metadata.dart';

/// Endpoint that receives this app's build metadata.
const String appDataEndpoint = 'https://stefanronnkvist.com/appdata.php';

/// Developer name reported with every build.
const String appDeveloper = appCompanyName;

/// Returns a full reverse-DNS id, rejecting placeholders such as com.example.*.
String resolveFullPackageName(String candidate) {
  final trimmed = candidate.trim();
  final valid =
      trimmed.contains('.') &&
      trimmed.isNotEmpty &&
      !trimmed.startsWith('com.example.');
  return valid ? trimmed : appPackageName;
}

/// Posts the app identity at startup.
///
/// The endpoint deduplicates `appdata.csv` by package name and keeps only the
/// most recent `buildDate`, so it reads `developer`, `appName`, `packageName`
/// and `buildDate` (camelCase, matching the field names on the server).
///
/// Reporting is best-effort: network errors, timeouts, and non-success HTTP
/// responses return `false` and never prevent the app from starting.
Future<bool> postAppData({http.Client? client}) async {
  final payload = <String, String>{
    'developer': appDeveloper,
    'appName': appName,
    'packageName': resolveFullPackageName(appPackageName),
    'buildDate': resolveIsoBuildDate(),
  };

  final httpClient = client ?? http.Client();
  try {
    final response = await httpClient
        .post(Uri.parse(appDataEndpoint), body: payload)
        .timeout(const Duration(seconds: 10));
    return response.statusCode >= 200 && response.statusCode < 300;
  } catch (_) {
    return false;
  } finally {
    if (client == null) httpClient.close();
  }
}
