// KAYAN — Product Source Providers
// Two independent sources: Taager + KYMEET Perfumes
//
// CREDENTIALS REQUIRED BEFORE GOING LIVE:
// ─────────────────────────────────────────────────────────────
// TAAGER:
//   TAAGER_API_BASE_URL=https://api.taager.com/v1   (verify exact URL)
//   TAAGER_API_KEY=<your_key>
//   TAAGER_MERCHANT_ID=<your_merchant_id>
//   Docs: https://docs.taager.com (verify URL with Taager support)
//
// KYMEET:
//   KYMEET_API_BASE_URL=https://kymeet-perfumes.com/wp-json/wc/v3
//   KYMEET_API_KEY=<consumer_key>
//   KYMEET_API_SECRET=<consumer_secret>
//   (Likely WooCommerce REST API — verify with site owner)
//
// NEVER hard-code credentials here or in any Flutter source file.
// ─────────────────────────────────────────────────────────────
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/services/country_currency_service.dart';

// ══════════════════════════════════════════════════════════════
// SHARED MODELS
// ══════════════════════════════════════════════════════════════

enum ProductSource { taager, kymeet, manual }

class ProductPrice {
  const ProductPrice({
    required this.sourcePrice,
    required this.currency,
    this.suggestedPrice,
    this.adminPrice,
    this.updatedAt,
  });

  final double sourcePrice;       // Raw price from data source
  final String currency;          // ISO 4217
  final double? suggestedPrice;   // Suggested retail from source
  final double? adminPrice;       // Override set by admin panel
  final DateTime? updatedAt;

  /// Final price shown to customer:
  /// adminPrice > suggestedPrice > sourcePrice
  double get finalPrice =>
      adminPrice ?? suggestedPrice ?? sourcePrice;

  bool get hasAdminOverride => adminPrice != null;
}

class SourceProduct {
  const SourceProduct({
    required this.id,
    required this.externalId,
    required this.source,
    required this.nameAr,
    required this.nameEn,
    required this.descriptionAr,
    required this.categoryId,
    required this.price,
    required this.imageUrls,
    this.brand,
    this.stockStatus = 'in_stock',
    this.availableCountries = const [],
    this.variants = const [],
    this.syncedAt,
  });

  final String id;
  final String externalId;        // ID from the external source
  final ProductSource source;
  final String nameAr;
  final String nameEn;
  final String descriptionAr;
  final String categoryId;
  final ProductPrice price;
  final List<String> imageUrls;
  final String? brand;
  final String stockStatus;        // in_stock | out_of_stock | limited
  final List<String> availableCountries; // ISO 3166-1 alpha-2
  final List<Map<String, dynamic>> variants;
  final DateTime? syncedAt;

  bool get isAvailable => stockStatus == 'in_stock' || stockStatus == 'limited';

  /// Whether this product is available in the given country code
  bool availableIn(String countryCode) =>
      availableCountries.isEmpty || availableCountries.contains(countryCode);
}

// ══════════════════════════════════════════════════════════════
// TAAGER REPOSITORY
// ══════════════════════════════════════════════════════════════

abstract class TaagerRepository {
  Future<List<SourceProduct>> fetchProducts({
    required String countryCode,
    String? categoryId,
    int page = 1,
    int perPage = 20,
  });
  Future<SourceProduct?> fetchProductDetail(String externalId, String countryCode);
  Future<List<Map<String, dynamic>>> fetchCategories(String countryCode);
}

class TaagerMockRepository implements TaagerRepository {
  @override
  Future<List<SourceProduct>> fetchProducts({
    required String countryCode,
    String? categoryId,
    int page = 1,
    int perPage = 20,
  }) async {
    await Future.delayed(const Duration(milliseconds: 700));
    // Returns empty until real credentials provided
    return [];
  }

  @override
  Future<SourceProduct?> fetchProductDetail(String externalId, String countryCode) async {
    return null;
  }

  @override
  Future<List<Map<String, dynamic>>> fetchCategories(String countryCode) async {
    return [];
  }
}

// ══════════════════════════════════════════════════════════════
// KYMEET REPOSITORY
// ══════════════════════════════════════════════════════════════

abstract class KymeetRepository {
  Future<List<SourceProduct>> fetchProducts({String? categoryId, int page = 1});
  Future<SourceProduct?> fetchProductDetail(String externalId);
  Future<List<Map<String, dynamic>>> fetchCategories();
}

class KymeetMockRepository implements KymeetRepository {
  @override
  Future<List<SourceProduct>> fetchProducts({String? categoryId, int page = 1}) async {
    await Future.delayed(const Duration(milliseconds: 600));
    // Returns empty until real credentials provided
    return [];
  }

  @override
  Future<SourceProduct?> fetchProductDetail(String externalId) async {
    return null;
  }

  @override
  Future<List<Map<String, dynamic>>> fetchCategories() async {
    return [
      {'id': 'perfumes', 'nameAr': 'العطور', 'nameEn': 'Perfumes'},
      {'id': 'bakhoor', 'nameAr': 'البخور', 'nameEn': 'Bakhoor'},
      {'id': 'musk', 'nameAr': 'المسك', 'nameEn': 'Musk'},
      {'id': 'mabkhar', 'nameAr': 'المبخرة', 'nameEn': 'Mabkhar'},
      {'id': 'beauty', 'nameAr': 'العناية والجمال', 'nameEn': 'Beauty & Care'},
      {'id': 'sets', 'nameAr': 'مجموعات العطور', 'nameEn': 'Perfume Sets'},
    ];
  }
}

// ══════════════════════════════════════════════════════════════
// UNIFIED PRODUCT REPOSITORY
// Merges both sources for the UI layer.
// ══════════════════════════════════════════════════════════════

class ProductRepository {
  ProductRepository({
    required this.taager,
    required this.kymeet,
  });

  final TaagerRepository taager;
  final KymeetRepository kymeet;

  /// Fetch all products for a country, optionally filtered by source
  Future<List<SourceProduct>> fetchProducts({
    required String countryCode,
    bool includeTaager = true,
    bool includeKymeet = true,
    String? categoryId,
  }) async {
    final futures = <Future<List<SourceProduct>>>[];

    if (includeTaager) {
      futures.add(taager.fetchProducts(countryCode: countryCode, categoryId: categoryId));
    }

    // KYMEET only for Egypt (until more countries are confirmed)
    if (includeKymeet && countryCode == 'EG') {
      futures.add(kymeet.fetchProducts(categoryId: categoryId));
    }

    final results = await Future.wait(futures);
    final combined = results.expand((r) => r).toList();

    // Sort: available products first
    combined.sort((a, b) {
      if (a.isAvailable && !b.isAvailable) return -1;
      if (!a.isAvailable && b.isAvailable) return 1;
      return 0;
    });

    return combined;
  }
}

// ══════════════════════════════════════════════════════════════
// PROVIDERS
// ══════════════════════════════════════════════════════════════

final taagerRepositoryProvider = Provider<TaagerRepository>((ref) {
  // TODO: return TaagerApiRepository() once credentials are set
  return TaagerMockRepository();
});

final kymeetRepositoryProvider = Provider<KymeetRepository>((ref) {
  // TODO: return KymeetApiRepository() once credentials are set
  return KymeetMockRepository();
});

final productRepositoryProvider = Provider<ProductRepository>((ref) {
  return ProductRepository(
    taager: ref.read(taagerRepositoryProvider),
    kymeet: ref.read(kymeetRepositoryProvider),
  );
});

final shopProductsProvider = FutureProvider<List<SourceProduct>>((ref) {
  final country = ref.watch(selectedCountryProvider);
  final repo = ref.read(productRepositoryProvider);
  return repo.fetchProducts(
    countryCode: country.code,
    includeTaager: country.supportsTaager,
    includeKymeet: country.supportsKymeet,
  );
});

final kymeetCategoriesProvider = FutureProvider<List<Map<String, dynamic>>>((ref) {
  return ref.read(kymeetRepositoryProvider).fetchCategories();
});
