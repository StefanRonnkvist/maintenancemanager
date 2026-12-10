import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:maintenancemanager/services/app_data_uploader.dart';

void main() {
  group('uploadCurrentAppData', () {
    test('posts the current app row as correctly escaped CSV', () async {
      final client = MockClient((request) async {
        expect(request.method, 'POST');
        expect(request.url, appDataUploadUri);
        expect(request.headers['content-type'], 'text/csv; charset=utf-8');
        expect(
          request.body,
          'developer,app_name,package_name,build_date\n'
          '"Stefan Ronnkvist","Maintenance, Manager","com.example.app","12/07/2026"\n',
        );
        return http.Response('uploaded', 200);
      });

      final response = await uploadCurrentAppData(
        client: client,
        appName: 'Maintenance, Manager',
        packageName: 'com.example.app',
        buildDate: DateTime(2026, 12, 7),
      );

      expect(response.statusCode, 200);
      expect(response.body, 'uploaded');
    });

    test('throws when the server rejects the upload', () async {
      final client = MockClient((_) async => http.Response('forbidden', 403));

      expect(
        () => uploadCurrentAppData(
          client: client,
          appName: 'Example',
          packageName: 'com.example.app',
          buildDate: DateTime(2026, 12, 7),
        ),
        throwsA(isA<http.ClientException>()),
      );
    });
  });
}
