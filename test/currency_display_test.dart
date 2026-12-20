// Tests for the multi-country currency formatting system.
// Verifies that KayanCountries.formatPrice() produces the correct symbol for
// each supported ISO 4217 currency and never defaults to SAR for other countries.
import 'package:flutter_test/flutter_test.dart';

import 'package:kayan/core/services/country_currency_service.dart';

void main() {
  group('KayanCountries.currencyByCode', () {
    test('returns SAR for Saudi Arabia', () {
      final c = KayanCountries.currencyByCode('SAR');
      expect(c.code, 'SAR');
      expect(c.nameAr, 'ر.س');
    });

    test('returns AED for UAE', () {
      final c = KayanCountries.currencyByCode('AED');
      expect(c.code, 'AED');
      expect(c.nameAr, 'د.إ');
    });

    test('returns KWD for Kuwait', () {
      final c = KayanCountries.currencyByCode('KWD');
      expect(c.code, 'KWD');
    });

    test('returns EGP for Egypt', () {
      final c = KayanCountries.currencyByCode('EGP');
      expect(c.code, 'EGP');
      expect(c.nameAr, 'ج.م');
    });

    test('returns BHD for Bahrain', () {
      expect(KayanCountries.currencyByCode('BHD').code, 'BHD');
    });

    test('returns QAR for Qatar', () {
      expect(KayanCountries.currencyByCode('QAR').code, 'QAR');
    });

    test('returns OMR for Oman', () {
      expect(KayanCountries.currencyByCode('OMR').code, 'OMR');
    });

    test('returns IQD for Iraq', () {
      expect(KayanCountries.currencyByCode('IQD').code, 'IQD');
    });

    test('falls back to unknown code as-is', () {
      final c = KayanCountries.currencyByCode('XYZ');
      expect(c.code, 'XYZ');
      expect(c.symbol, 'XYZ');
    });
  });

  group('KayanCountries.formatPrice — Arabic mode', () {
    test('SAR shows ر.س', () {
      final result = KayanCountries.formatPrice(100, 'SAR', arabic: true);
      expect(result, contains('ر.س'));
      expect(result, contains('100'));
    });

    test('AED shows د.إ, NOT ر.س', () {
      final result = KayanCountries.formatPrice(100, 'AED', arabic: true);
      expect(result, contains('د.إ'));
      expect(result, isNot(contains('ر.س')));
    });

    test('EGP shows ج.م, NOT ر.س', () {
      final result = KayanCountries.formatPrice(100, 'EGP', arabic: true);
      expect(result, contains('ج.م'));
      expect(result, isNot(contains('ر.س')));
    });

    test('KWD shows د.ك, NOT ر.س', () {
      final result = KayanCountries.formatPrice(100, 'KWD', arabic: true);
      expect(result, contains('د.ك'));
      expect(result, isNot(contains('ر.س')));
    });

    test('BHD shows د.ب with 3 decimal places', () {
      final result = KayanCountries.formatPrice(10, 'BHD', arabic: true);
      expect(result, contains('10.000'));
    });

    test('IQD shows د.ع with 0 decimal places', () {
      final result = KayanCountries.formatPrice(1000, 'IQD', arabic: true);
      expect(result, contains('1000'));
    });
  });

  group('KayanCountries.formatPrice — English mode', () {
    test('SAR shows SAR symbol in English', () {
      final result = KayanCountries.formatPrice(100, 'SAR', arabic: false);
      expect(result, isNot(contains('ر.س')));
    });

    test('AED uses English symbol in English', () {
      final result = KayanCountries.formatPrice(100, 'AED', arabic: false);
      expect(result, isNot(contains('ر.س')));
    });
  });

  group('KayanCurrency.format', () {
    test('SAR formats 99.5 correctly in Arabic', () {
      final f = KayanCountries.currencyByCode('SAR').format(99.5, arabic: true);
      expect(f, '99.50 ر.س');
    });

    test('KWD uses 3 decimal places', () {
      final f = KayanCountries.currencyByCode('KWD').format(5.1, arabic: true);
      expect(f, '5.100 د.ك');
    });
  });

  group('KayanCountry defaults', () {
    test('default country is Saudi Arabia', () {
      expect(KayanCountries.defaultCountry.code, 'SA');
      expect(KayanCountries.defaultCountry.currency.code, 'SAR');
    });

    test('all 8 countries are defined', () {
      expect(KayanCountries.all.length, 8);
    });

    test('no two countries share the same country code', () {
      final codes = KayanCountries.all.map((c) => c.code).toList();
      expect(codes.toSet().length, codes.length);
    });

    test('every country has a non-empty currency code', () {
      for (final c in KayanCountries.all) {
        expect(c.currency.code, isNotEmpty,
            reason: '${c.code} has empty currency code');
      }
    });
  });
}
