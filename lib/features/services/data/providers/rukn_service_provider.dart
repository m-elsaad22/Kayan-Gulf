// KAYAN — Rukn El Tatawer Service Provider
// Source: https://www.rukn-eltatawer.com/
//
// STATUS: CREDENTIALS REQUIRED
// ─────────────────────────────────────────────────────────────
// This layer is ready to be wired to the real API once the
// owner of rukn-eltatawer.com provides one of:
//   1. REST API credentials (URL + API key)
//   2. WordPress REST API endpoint (if site uses WordPress)
//   3. WooCommerce API consumer key/secret (if applicable)
//
// Set the following environment variables before connecting:
//   RUKN_API_BASE_URL=https://api.rukn-eltatawer.com/wp-json/wc/v3
//   RUKN_API_KEY=<consumer_key>
//   RUKN_API_SECRET=<consumer_secret>
//
// NEVER hard-code these values in source code or commit them to Git.
// ─────────────────────────────────────────────────────────────
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/services/api_integration_registry.dart';

// ══════════════════════════════════════════════════════════════
// DATA MODELS
// ══════════════════════════════════════════════════════════════

class RuknService {
  const RuknService({
    required this.id,
    required this.externalId,  // ID from rukn-eltatawer.com
    required this.nameAr,
    required this.nameEn,
    required this.descriptionAr,
    required this.descriptionEn,
    required this.categoryId,
    required this.imageUrls,
    this.priceFrom,
    this.priceTo,
    this.coverageAreas = const [],
    this.durationHours,
    this.isAvailable = true,
  });

  final String id;
  final String externalId;
  final String nameAr;
  final String nameEn;
  final String descriptionAr;
  final String descriptionEn;
  final String categoryId;
  final List<String> imageUrls;
  final double? priceFrom;    // null = "request a quote"
  final double? priceTo;
  final List<String> coverageAreas;
  final double? durationHours;
  final bool isAvailable;

  String get displayName => nameAr;
  bool get hasPricing => priceFrom != null;
}

class RuknCategory {
  const RuknCategory({
    required this.id,
    required this.externalId,
    required this.nameAr,
    required this.nameEn,
    required this.iconUrl,
    this.serviceCount = 0,
  });

  final String id;
  final String externalId;
  final String nameAr;
  final String nameEn;
  final String iconUrl;
  final int serviceCount;
}

class RuknServiceRequest {
  const RuknServiceRequest({
    required this.serviceId,
    required this.clientName,
    required this.phone,
    required this.country,
    required this.city,
    required this.area,
    required this.address,
    required this.serviceType,
    this.additionalDetails,
    this.preferredDate,
    this.imagePaths = const [],
  });

  final String serviceId;
  final String clientName;
  final String phone;
  final String country;
  final String city;
  final String area;
  final String address;
  final String serviceType;
  final String? additionalDetails;
  final DateTime? preferredDate;
  final List<String> imagePaths;
}

// ══════════════════════════════════════════════════════════════
// DATA LAYER — Ready for real API; uses local fallback for now
// ══════════════════════════════════════════════════════════════

abstract class RuknServiceRepository {
  Future<List<RuknCategory>> fetchCategories();
  Future<List<RuknService>> fetchServices({String? categoryId});
  Future<RuknService?> fetchServiceDetail(String serviceId);
  Future<bool> submitServiceRequest(RuknServiceRequest request);
}

/// Offline / demo implementation.
/// Replace with [RuknApiRepository] once credentials are available.
class RuknMockRepository implements RuknServiceRepository {
  @override
  Future<List<RuknCategory>> fetchCategories() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return _mockCategories;
  }

  @override
  Future<List<RuknService>> fetchServices({String? categoryId}) async {
    await Future.delayed(const Duration(milliseconds: 600));
    final all = _mockServices;
    if (categoryId == null) return all;
    return all.where((s) => s.categoryId == categoryId).toList();
  }

  @override
  Future<RuknService?> fetchServiceDetail(String serviceId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    try {
      return _mockServices.firstWhere((s) => s.id == serviceId);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<bool> submitServiceRequest(RuknServiceRequest request) async {
    // TODO: Send to Rukn El Tatawer official API or WhatsApp integration
    // when credentials are provided.
    // For now: returns false with a note to use official contact.
    return false;
  }

  // ── Mock data (derived from public website content) ──────
  static const _mockCategories = [
    RuknCategory(id: 'leaks', externalId: 'leaks', nameAr: 'كشف تسربات المياه', nameEn: 'Water Leak Detection', iconUrl: '', serviceCount: 5),
    RuknCategory(id: 'insulation', externalId: 'insulation', nameAr: 'عزل الأسطح', nameEn: 'Roof Insulation', iconUrl: '', serviceCount: 4),
    RuknCategory(id: 'ac', externalId: 'ac', nameAr: 'صيانة التكييف', nameEn: 'AC Maintenance', iconUrl: '', serviceCount: 6),
    RuknCategory(id: 'electric', externalId: 'electric', nameAr: 'أعمال الكهرباء', nameEn: 'Electrical Works', iconUrl: '', serviceCount: 5),
    RuknCategory(id: 'plumbing', externalId: 'plumbing', nameAr: 'أعمال السباكة', nameEn: 'Plumbing', iconUrl: '', serviceCount: 7),
    RuknCategory(id: 'painting', externalId: 'painting', nameAr: 'أعمال الدهانات', nameEn: 'Painting', iconUrl: '', serviceCount: 4),
    RuknCategory(id: 'cleaning', externalId: 'cleaning', nameAr: 'خدمات التنظيف', nameEn: 'Cleaning Services', iconUrl: '', serviceCount: 8),
    RuknCategory(id: 'general', externalId: 'general', nameAr: 'صيانة عامة', nameEn: 'General Maintenance', iconUrl: '', serviceCount: 10),
  ];

  static const _mockServices = [
    RuknService(
      id: 'leak-detect-1', externalId: 'leak-detect-1',
      nameAr: 'كشف تسربات المياه بالأجهزة الحديثة',
      nameEn: 'Water Leak Detection with Modern Devices',
      descriptionAr: 'خدمة كشف تسربات المياه باستخدام أحدث الأجهزة الإلكترونية دون تكسير',
      descriptionEn: 'Water leak detection using the latest electronic devices without breaking walls',
      categoryId: 'leaks', imageUrls: [], coverageAreas: ['الرياض', 'جدة', 'الدمام'],
    ),
    RuknService(
      id: 'ac-service-1', externalId: 'ac-service-1',
      nameAr: 'صيانة وتنظيف المكيفات',
      nameEn: 'AC Service and Cleaning',
      descriptionAr: 'تنظيف شامل وصيانة دورية لأنظمة التكييف المركزي والسبليت',
      descriptionEn: 'Complete cleaning and periodic maintenance for central and split AC systems',
      categoryId: 'ac', imageUrls: [], coverageAreas: ['الرياض', 'جدة'],
    ),
  ];
}

// ══════════════════════════════════════════════════════════════
// PROVIDERS
// ══════════════════════════════════════════════════════════════

final ruknRepositoryProvider = Provider<RuknServiceRepository>((ref) {
  // TODO: Return RuknApiRepository(credentials) once wired
  return RuknMockRepository();
});

final ruknCategoriesProvider = FutureProvider<List<RuknCategory>>((ref) {
  return ref.read(ruknRepositoryProvider).fetchCategories();
});

final ruknServicesProvider = FutureProvider.family<List<RuknService>, String?>(
  (ref, categoryId) =>
      ref.read(ruknRepositoryProvider).fetchServices(categoryId: categoryId),
);

final ruknServiceDetailProvider = FutureProvider.family<RuknService?, String>(
  (ref, id) => ref.read(ruknRepositoryProvider).fetchServiceDetail(id),
);
