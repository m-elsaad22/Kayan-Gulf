// KAYAN — API Integration Registry
// Tracks the status of all external API integrations.
// Credentials are NEVER stored here — use environment variables or Secret Manager.
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum IntegrationStatus {
  notConfigured,    // No credentials provided yet
  credentialsRequired, // Needs API key / credentials from admin
  connected,        // Credentials valid, connection tested
  error,            // Connection failed
  disabled,         // Intentionally disabled for this environment
}

class IntegrationInfo {
  const IntegrationInfo({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    required this.description,
    required this.status,
    this.lastSyncAt,
    this.errorMessage,
    this.syncedCount = 0,
    this.website,
  });

  final String id;
  final String nameAr;
  final String nameEn;
  final String description;
  final IntegrationStatus status;
  final DateTime? lastSyncAt;
  final String? errorMessage;
  final int syncedCount;
  final String? website;

  IntegrationInfo copyWith({
    IntegrationStatus? status,
    DateTime? lastSyncAt,
    String? errorMessage,
    int? syncedCount,
  }) {
    return IntegrationInfo(
      id: id,
      nameAr: nameAr,
      nameEn: nameEn,
      description: description,
      status: status ?? this.status,
      lastSyncAt: lastSyncAt ?? this.lastSyncAt,
      errorMessage: errorMessage ?? this.errorMessage,
      syncedCount: syncedCount ?? this.syncedCount,
      website: website,
    );
  }
}

class IntegrationRegistryState {
  const IntegrationRegistryState({required this.integrations});

  final List<IntegrationInfo> integrations;

  IntegrationInfo? findById(String id) {
    try {
      return integrations.firstWhere((i) => i.id == id);
    } catch (_) {
      return null;
    }
  }
}

class IntegrationRegistry extends StateNotifier<IntegrationRegistryState> {
  IntegrationRegistry() : super(_initial);

  static final _initial = IntegrationRegistryState(
    integrations: [
      const IntegrationInfo(
        id: 'rukn_el_tatawer',
        nameAr: 'ركن التطور',
        nameEn: 'Rukn El Tatawer',
        description: 'خدمات منزلية — الموقع: rukn-eltatawer.com',
        status: IntegrationStatus.credentialsRequired,
        website: 'https://www.rukn-eltatawer.com/',
      ),
      const IntegrationInfo(
        id: 'taager',
        nameAr: 'منصة تاجر',
        nameEn: 'Taager',
        description: 'منتجات التجارة الإلكترونية — الموقع: taager.com',
        status: IntegrationStatus.credentialsRequired,
        website: 'https://taager.com/',
      ),
      const IntegrationInfo(
        id: 'kymeet',
        nameAr: 'كيميت للعطور',
        nameEn: 'KYMEET Perfumes',
        description: 'عطور ومنتجات العناية — الموقع: kymeet-perfumes.com',
        status: IntegrationStatus.credentialsRequired,
        website: 'https://kymeet-perfumes.com/',
      ),
    ],
  );

  /// Update the status of an integration
  void updateStatus(String id, IntegrationStatus status, {
    String? errorMessage,
    int? syncedCount,
  }) {
    state = IntegrationRegistryState(
      integrations: state.integrations.map((i) {
        if (i.id != id) return i;
        return i.copyWith(
          status: status,
          lastSyncAt: status == IntegrationStatus.connected ? DateTime.now() : i.lastSyncAt,
          errorMessage: errorMessage,
          syncedCount: syncedCount,
        );
      }).toList(),
    );
  }
}

final integrationRegistryProvider =
    StateNotifierProvider<IntegrationRegistry, IntegrationRegistryState>(
  (ref) => IntegrationRegistry(),
);
