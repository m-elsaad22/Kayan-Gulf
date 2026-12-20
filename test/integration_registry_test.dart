// Tests for the IntegrationRegistry — vendor integration status tracking.
// Verifies that the registry correctly represents integration states and
// that no integration is shown as "Connected" without actual credentials.
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:kayan/core/services/api_integration_registry.dart';

void main() {
  group('IntegrationRegistry — initial state', () {
    late ProviderContainer container;

    setUp(() {
      container = ProviderContainer();
    });

    tearDown(() {
      container.dispose();
    });

    test('all integrations default to credentialsRequired or notConfigured', () {
      final registry = container.read(integrationRegistryProvider);
      for (final info in registry.integrations) {
        expect(
          [IntegrationStatus.credentialsRequired, IntegrationStatus.notConfigured]
              .contains(info.status),
          isTrue,
          reason:
              '${info.nameEn} must not be Connected without real credentials',
        );
      }
    });

    test('no integration is Connected on initial load', () {
      final registry = container.read(integrationRegistryProvider);
      final connected = registry.integrations
          .where((i) => i.status == IntegrationStatus.connected);
      expect(connected, isEmpty,
          reason: 'No integration should be Connected without real API credentials');
    });

    test('registry exposes 3 integrations (Rukn, Taager, KYMEET)', () {
      final registry = container.read(integrationRegistryProvider);
      expect(registry.integrations.length, 3);
    });

    test('all integration names are non-empty', () {
      final registry = container.read(integrationRegistryProvider);
      for (final info in registry.integrations) {
        expect(info.nameAr, isNotEmpty);
        expect(info.nameEn, isNotEmpty);
      }
    });

    test('lastSyncAt is null before any real sync', () {
      final registry = container.read(integrationRegistryProvider);
      for (final info in registry.integrations) {
        expect(info.lastSyncAt, isNull,
            reason: '${info.nameEn}: lastSyncAt must be null until real sync occurs');
      }
    });

    test('syncedCount is 0 before any real sync', () {
      final registry = container.read(integrationRegistryProvider);
      for (final info in registry.integrations) {
        expect(info.syncedCount, 0,
            reason: '${info.nameEn}: syncedCount must be 0 until real sync occurs');
      }
    });
  });

  group('IntegrationStatus enum', () {
    test('all status values are defined', () {
      expect(IntegrationStatus.values, hasLength(5));
      expect(IntegrationStatus.values, contains(IntegrationStatus.connected));
      expect(IntegrationStatus.values, contains(IntegrationStatus.credentialsRequired));
      expect(IntegrationStatus.values, contains(IntegrationStatus.error));
      expect(IntegrationStatus.values, contains(IntegrationStatus.disabled));
      expect(IntegrationStatus.values, contains(IntegrationStatus.notConfigured));
    });
  });
}
