import 'package:http/http.dart' as http;
import 'package:package_info_plus/package_info_plus.dart';

import '../app/app_metadata.dart' as app_metadata;

/// The server endpoint that accepts an app-data CSV upload.
final Uri appDataUploadUri = Uri(
  scheme: 'https',
  host: 'stefanronnkvisdt.com',
  path: '/appdata.csv',
);

/// Uploads one CSV row describing the currently installed app.
///
/// The CSV columns match the published appdata.csv schema. The server must
/// accept a POST request with a `text/csv` body; failures are surfaced as
/// [http.ClientException] or [http.Response] status errors.
Future<http.Response> uploadCurrentAppData({
  http.Client? client,
  PackageInfo? packageInfo,
  String? appName,
  String? packageName,
  DateTime? buildDate,
}) async {
  final info =
      packageInfo ??
      (appName == null || packageName == null
          ? await PackageInfo.fromPlatform()
          : null);
  final currentAppName = appName ?? info!.appName;
  final currentPackageName = packageName ?? info!.packageName;
  final date = buildDate ?? DateTime.now();
  final csv = StringBuffer()
    ..writeln('developer,app_name,package_name,build_date')
    ..writeln(
      [
        app_metadata.appCompanyName,
        currentAppName,
        currentPackageName,
        '${date.month.toString().padLeft(2, '0')}/'
            '${date.day.toString().padLeft(2, '0')}/${date.year}',
      ].map(_escapeCsvField).join(','),
    );

  final httpClient = client ?? http.Client();
  try {
    final response = await httpClient
        .post(
          appDataUploadUri,
          headers: const {
            'Content-Type': 'text/csv; charset=utf-8',
            'Accept': 'text/plain, application/json, */*',
          },
          body: csv.toString(),
        )
        .timeout(const Duration(seconds: 20));

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw http.ClientException(
        'App-data upload failed with HTTP ${response.statusCode}.',
        appDataUploadUri,
      );
    }
    return response;
  } finally {
    if (client == null) httpClient.close();
  }
}

String _escapeCsvField(String value) {
  final quote = String.fromCharCode(34);
  final escaped = value.replaceAll(quote, '$quote$quote');
  return '$quote$escaped$quote';
}
