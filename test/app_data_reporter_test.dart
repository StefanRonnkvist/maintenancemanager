import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:maintenancemanager/services/app_data_reporter.dart';

void main() {
  group('postAppData', () {
    test('posts the four camelCase fields form-urlencoded', () async {
      late http.Request captured;
      final client = MockClient((request) async {
        captured = request;
        return http.Response('Success', 200);
      });

      final ok = await postAppData(client: client);

      expect(ok, isTrue);
      expect(captured.method, 'POST');
      expect(captured.url.toString(), appDataEndpoint);
      expect(
        captured.headers['content-type'],
        startsWith('application/x-www-form-urlencoded'),
      );
      final body = Uri.splitQueryString(captured.body);
      expect(body.keys.toSet(), {
        'developer',
        'appName',
        'packageName',
        'buildDate',
      });
      expect(body['developer'], 'Stefan Ronnkvist');
      expect(body['appName'], 'Maintenance Manager');
      expect(body['packageName'], 'com.stefanronnkvist.maintenancemanager');
      expect(body['buildDate'], matches(RegExp(r'^\d{4}-\d{2}-\d{2}$')));
    });

    test('rejects placeholder package names', () {
      expect(
        resolveFullPackageName('com.example.app'),
        'com.stefanronnkvist.maintenancemanager',
      );
      expect(
        resolveFullPackageName('com.stefanronnkvist.maintenancemanager'),
        'com.stefanronnkvist.maintenancemanager',
      );
    });

    test('returns false on a server error and on a thrown exception', () async {
      final failing = MockClient((_) async => http.Response('nope', 500));
      expect(await postAppData(client: failing), isFalse);

      final throwing = MockClient(
        (_) async => throw const SocketException('offline'),
      );
      expect(await postAppData(client: throwing), isFalse);
    });
  });
}
