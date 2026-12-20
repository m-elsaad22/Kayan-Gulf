// Tests that demo admin credentials are guarded by AppConfig.useMockData.
// In production mode (KAYAN_USE_MOCK_DATA=false), login() must return false
// for the demo password so that only real Firebase Auth can grant admin access.
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:kayan/core/services/admin_data_service.dart';
import 'package:kayan/core/config/app_config.dart';

void main() {
  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    // Suppress method-channel calls for plugins not needed in tests.
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/shared_preferences'),
            (MethodCall call) async {
      if (call.method == 'getAll') return <String, Object>{};
      if (call.method == 'setBool') return true;
      if (call.method == 'setString') return true;
      if (call.method == 'remove') return true;
      return null;
    });
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
  });

  group('AdminDataService — demo auth guard', () {
    test('isDemoAuthAllowed reflects AppConfig.useMockData', () {
      expect(AdminDataService.isDemoAuthAllowed, AppConfig.useMockData);
    });

    test('isDemoAuthAllowed is true in default test environment', () {
      // flutter test does not set KAYAN_USE_MOCK_DATA=false,
      // so the default (true) must hold.
      expect(AdminDataService.isDemoAuthAllowed, isTrue);
    });

    test('login() returns true for correct demo credentials in mock mode', () async {
      if (!AppConfig.useMockData) {
        // Skip in production — demo credentials are disabled.
        return;
      }
      final service = AdminDataService.instance;
      await service.initialize();
      final result = await service.login('admin', 'kayan@admin');
      expect(result, isTrue);
      await service.logout();
    });

    test('login() returns false for wrong credentials in mock mode', () async {
      if (!AppConfig.useMockData) return;
      final service = AdminDataService.instance;
      await service.initialize();
      final result = await service.login('admin', 'wrong-password');
      expect(result, isFalse);
    });

    test('login() returns false for empty credentials', () async {
      if (!AppConfig.useMockData) return;
      final service = AdminDataService.instance;
      await service.initialize();
      final result = await service.login('', '');
      expect(result, isFalse);
    });
  });

  group('AppConfig — production mode contract', () {
    test('useMockData is a compile-time bool', () {
      expect(AppConfig.useMockData, isA<bool>());
    });

    test('when useMockData is false, demo auth must be disabled', () {
      // This test documents the production contract.
      // Run with --dart-define=KAYAN_USE_MOCK_DATA=false to verify.
      if (!AppConfig.useMockData) {
        expect(AdminDataService.isDemoAuthAllowed, isFalse,
            reason: 'Demo credentials must be disabled in production mode');
      }
    });
  });
}
