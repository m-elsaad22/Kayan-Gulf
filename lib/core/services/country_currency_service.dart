// KAYAN — Country & Currency Management Service
// Each country defines its own currency, available sections, and product sources.
// ISO 4217 currency codes used throughout.
import 'package:flutter_riverpod/flutter_riverpod.dart';

// ═══════════════════════════════════════════════════════════════
// DATA MODELS
// ═══════════════════════════════════════════════════════════════

class KayanCountry {
  const KayanCountry({
    required this.code,         // ISO 3166-1 alpha-2
    required this.nameAr,
    required this.nameEn,
    required this.flagEmoji,
    required this.currency,
    required this.phonePrefix,
    this.supportsTaager  = false,
    this.supportsKymeet  = false,
    this.supportsRukn    = false,
    this.cities          = const [],
  });

  final String code;
  final String nameAr;
  final String nameEn;
  final String flagEmoji;
  final KayanCurrency currency;
  final String phonePrefix;
  final bool supportsTaager;   // Taager product catalog available
  final bool supportsKymeet;   // KYMEET perfumes available (Egypt only for now)
  final bool supportsRukn;     // Rukn El Tatawer services available
  final List<String> cities;
}

class KayanCurrency {
  const KayanCurrency({
    required this.code,         // ISO 4217
    required this.nameAr,
    required this.nameEn,
    required this.symbol,
    this.decimalDigits = 2,
  });

  final String code;
  final String nameAr;
  final String nameEn;
  final String symbol;
  final int decimalDigits;

  /// Format a price with this currency.
  String format(double amount, {bool arabic = true}) {
    final fixedAmount = amount.toStringAsFixed(decimalDigits);
    return arabic ? '$fixedAmount ${nameAr}' : '$fixedAmount $symbol';
  }
}

// ═══════════════════════════════════════════════════════════════
// SUPPORTED COUNTRIES CATALOG
// ═══════════════════════════════════════════════════════════════

abstract final class KayanCountries {
  static const KayanCurrency egp = KayanCurrency(
    code: 'EGP', nameAr: 'ج.م', nameEn: 'EGP', symbol: 'E£', decimalDigits: 2,
  );
  static const KayanCurrency sar = KayanCurrency(
    code: 'SAR', nameAr: 'ر.س', nameEn: 'SAR', symbol: '﷼', decimalDigits: 2,
  );
  static const KayanCurrency aed = KayanCurrency(
    code: 'AED', nameAr: 'د.إ', nameEn: 'AED', symbol: 'AED', decimalDigits: 2,
  );
  static const KayanCurrency kwd = KayanCurrency(
    code: 'KWD', nameAr: 'د.ك', nameEn: 'KWD', symbol: 'KD', decimalDigits: 3,
  );
  static const KayanCurrency iqd = KayanCurrency(
    code: 'IQD', nameAr: 'د.ع', nameEn: 'IQD', symbol: 'IQD', decimalDigits: 0,
  );
  static const KayanCurrency omr = KayanCurrency(
    code: 'OMR', nameAr: 'ر.ع', nameEn: 'OMR', symbol: 'OMR', decimalDigits: 3,
  );
  static const KayanCurrency bhd = KayanCurrency(
    code: 'BHD', nameAr: 'د.ب', nameEn: 'BHD', symbol: 'BD', decimalDigits: 3,
  );
  static const KayanCurrency qar = KayanCurrency(
    code: 'QAR', nameAr: 'ر.ق', nameEn: 'QAR', symbol: 'QR', decimalDigits: 2,
  );

  static const List<KayanCountry> all = [
    KayanCountry(
      code: 'EG', nameAr: 'مصر', nameEn: 'Egypt', flagEmoji: '🇪🇬',
      currency: egp, phonePrefix: '+20',
      supportsTaager: true,  // Taager has Egypt catalog
      supportsKymeet: true,  // KYMEET perfumes - Egypt only currently
      supportsRukn:   false,
      cities: ['القاهرة', 'الإسكندرية', 'الجيزة', 'الشروق', 'المنصورة', 'أسوان'],
    ),
    KayanCountry(
      code: 'SA', nameAr: 'المملكة العربية السعودية', nameEn: 'Saudi Arabia', flagEmoji: '🇸🇦',
      currency: sar, phonePrefix: '+966',
      supportsTaager: true,
      supportsKymeet: false,
      supportsRukn:   true,  // Rukn El Tatawer operates in Saudi
      cities: ['الرياض', 'جدة', 'مكة المكرمة', 'المدينة المنورة', 'الدمام', 'الخبر', 'تبوك'],
    ),
    KayanCountry(
      code: 'AE', nameAr: 'الإمارات العربية المتحدة', nameEn: 'UAE', flagEmoji: '🇦🇪',
      currency: aed, phonePrefix: '+971',
      supportsTaager: true,
      supportsKymeet: false,
      supportsRukn:   true,
      cities: ['دبي', 'أبوظبي', 'الشارقة', 'عجمان', 'رأس الخيمة', 'الفجيرة'],
    ),
    KayanCountry(
      code: 'KW', nameAr: 'الكويت', nameEn: 'Kuwait', flagEmoji: '🇰🇼',
      currency: kwd, phonePrefix: '+965',
      supportsTaager: true,
      supportsKymeet: false,
      supportsRukn:   false,
      cities: ['الكويت', 'السالمية', 'الجهراء', 'الفروانية'],
    ),
    KayanCountry(
      code: 'IQ', nameAr: 'العراق', nameEn: 'Iraq', flagEmoji: '🇮🇶',
      currency: iqd, phonePrefix: '+964',
      supportsTaager: false,
      supportsKymeet: false,
      supportsRukn:   false,
      cities: ['بغداد', 'البصرة', 'الموصل', 'أربيل', 'النجف'],
    ),
    KayanCountry(
      code: 'OM', nameAr: 'عُمان', nameEn: 'Oman', flagEmoji: '🇴🇲',
      currency: omr, phonePrefix: '+968',
      supportsTaager: false,
      supportsKymeet: false,
      supportsRukn:   false,
      cities: ['مسقط', 'صلالة', 'نزوى', 'صحار'],
    ),
    KayanCountry(
      code: 'BH', nameAr: 'البحرين', nameEn: 'Bahrain', flagEmoji: '🇧🇭',
      currency: bhd, phonePrefix: '+973',
      supportsTaager: false,
      supportsKymeet: false,
      supportsRukn:   false,
      cities: ['المنامة', 'المحرق', 'الرفاع'],
    ),
    KayanCountry(
      code: 'QA', nameAr: 'قطر', nameEn: 'Qatar', flagEmoji: '🇶🇦',
      currency: qar, phonePrefix: '+974',
      supportsTaager: false,
      supportsKymeet: false,
      supportsRukn:   false,
      cities: ['الدوحة', 'الريان', 'الوكرة'],
    ),
  ];

  /// ISO 4217 → KayanCurrency lookup (all currencies supported by KAYAN).
  static const Map<String, KayanCurrency> _currencyMap = {
    'SAR': sar,
    'AED': aed,
    'KWD': kwd,
    'BHD': bhd,
    'QAR': qar,
    'OMR': omr,
    'EGP': egp,
    'IQD': iqd,
  };

  /// Returns the KayanCurrency for the given ISO 4217 code.
  /// Falls back to a plain-code display if the currency is unknown.
  static KayanCurrency currencyByCode(String code) =>
      _currencyMap[code] ??
      KayanCurrency(code: code, nameAr: code, nameEn: code, symbol: code);

  /// Format a price with the correct symbol for the given ISO 4217 currency code.
  /// No currency conversion is performed — the amount is displayed as-is.
  static String formatPrice(double amount, String currencyCode,
      {bool arabic = true}) =>
      currencyByCode(currencyCode).format(amount, arabic: arabic);

  static KayanCountry? findByCode(String code) {
    try {
      return all.firstWhere((c) => c.code == code);
    } catch (_) {
      return null;
    }
  }

  static KayanCountry get defaultCountry =>
      all.firstWhere((c) => c.code == 'SA');
}

// ═══════════════════════════════════════════════════════════════
// PROVIDERS
// ═══════════════════════════════════════════════════════════════

/// Currently selected country provider.
/// Persisted via LocalStorageService in a real integration.
final selectedCountryProvider = StateProvider<KayanCountry>((ref) {
  // TODO: Load from LocalStorageService when user country preference is saved
  return KayanCountries.defaultCountry;
});

/// Derived: selected country's currency
final selectedCurrencyProvider = Provider<KayanCurrency>((ref) {
  return ref.watch(selectedCountryProvider).currency;
});

/// Format a price using the currently selected currency.
final priceFormatterProvider = Provider<String Function(double)>((ref) {
  final currency = ref.watch(selectedCurrencyProvider);
  return (double amount) => currency.format(amount);
});

/// Whether Taager is available in the current country
final taagerAvailableProvider = Provider<bool>((ref) {
  return ref.watch(selectedCountryProvider).supportsTaager;
});

/// Whether KYMEET is available in the current country
final kymeetAvailableProvider = Provider<bool>((ref) {
  return ref.watch(selectedCountryProvider).supportsKymeet;
});

/// Whether Rukn El Tatawer is available in the current country
final ruknAvailableProvider = Provider<bool>((ref) {
  return ref.watch(selectedCountryProvider).supportsRukn;
});
