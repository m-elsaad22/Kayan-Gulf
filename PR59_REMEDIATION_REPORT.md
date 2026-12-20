# PR #59 Remediation Report

**Branch:** `cursor/release-apk-obfuscated-527d`  
**Date:** 2026-12-19  
**Flutter:** 3.50.3 / Dart 3.14.3

---

## الملفات التي تم تعديلها

| الملف | نوع التغيير |
|-------|------------|
| `lib/core/services/country_currency_service.dart` | إضافة `currencyByCode()` + `formatPrice()` static helpers |
| `lib/features/home/data/models/home_models.dart` | إضافة `currency` field إلى `ProductCardModel` |
| `lib/features/ecommerce/shop/presentation/screens/shop_home_screen.dart` | ربط السعر بـ `KayanCountries.formatPrice()` + إضافة `_CountrySelectorRow` |
| `lib/features/ecommerce/shop/presentation/screens/shop_catalog_screen.dart` | إزالة SAR الثابت |
| `lib/features/ecommerce/shop/presentation/screens/shop_product_screen.dart` | إزالة SAR الثابت في السعر والسعر الأصلي |
| `lib/features/ecommerce/shop/presentation/screens/shop_cart_screen.dart` | ربط جميع أسعار السلة بـ `summary.currency` |
| `lib/features/ecommerce/shop/presentation/screens/shop_checkout_screen.dart` | ربط ملخص الطلب بـ `summary.currency` |
| `lib/features/ecommerce/shop/presentation/screens/shop_orders_screen.dart` | إضافة `currency` field + إزالة SAR الثابت |
| `lib/core/services/admin_data_service.dart` | إضافة `isDemoAuthAllowed` guard + حماية `login()` في Production |
| `lib/firebase_options.dart` | إضافة تعليق يوضح أن الملف config عامة وليس secrets |
| `lib/features/ecommerce/product/presentation/providers/product_providers.dart` | تصحيح تعليق VAT |

## الملفات الجديدة

| الملف | الغرض |
|-------|-------|
| `docs/FIREBASE_SECURITY.md` | توثيق كامل لأمان Firebase وما هو سر وما هو عام |
| `test/currency_display_test.dart` | 23 اختبار لنظام العملات (8 دول، Arabic/English، الصيغ) |
| `test/admin_auth_guard_test.dart` | 7 اختبارات للـ guard الذي يمنع Demo Auth في Production |
| `test/integration_registry_test.dart` | 7 اختبارات تؤكد أن لا تكامل يظهر "متصل" دون credentials حقيقية |

---

## 1. إصلاح العملات في المتجر

### المشكلة
6 شاشات في `lib/features/ecommerce/shop/presentation/screens/` كانت تعرض أسعارًا مع نص ثابت `'ر.س'` أو `'SAR'`، بصرف النظر عن الدولة المختارة.

### الحل المطبَّق
1. **أضفنا `currency: String` إلى `ProductCardModel`** (كان موجودًا في `ProductDetailModel` و`ProductDetailModel` فقط).
2. **أضفنا `currencyByCode()` و`formatPrice()` إلى `KayanCountries`** — lookup من ISO 4217 إلى `KayanCurrency`.
3. **أزلنا جميع النصوص الثابتة** من shop_home، shop_catalog، shop_product، shop_cart، shop_checkout، shop_orders.
4. **أضفنا `_CountrySelectorRow`** في shop_home_screen — يعرض الدولة والعملة الحالية ويتيح تغييرها من `selectedCountryProvider`.

### مبدأ العرض
لا يتم تحويل العملة. كل منتج يُعرض بعملته الأصلية (`product.currency`). السلة تستخدم `summary.currency` المشتق من المنتجات. عند اختيار دولة أخرى، يؤثر ذلك على تصفية المنتجات عبر `shopProductsProvider` (Taager/KYMEET) — لا على تحويل الأسعار.

**اختُبر:** `test/currency_display_test.dart` — 23 اختبارًا يغطي 8 دول وكلا لغتي العرض.

---

## 2. مراجعة Firebase Security

### المشكلة المُبلَّغ عنها
`lib/firebase_options.dart` مُتتبَّع في git ويحتوي على `apiKey`.

### التحليل الفعلي
Firebase `apiKey` في client configuration هو **قيمة عامة بالتصميم** — يُنشرها Google في الوثائق الرسمية:
> "Unlike how API keys are typically used, API keys for Firebase services are not used to control access to backend resources; that can only be done with Firebase Security Rules."
> — [firebase.google.com/docs/projects/api-keys](https://firebase.google.com/docs/projects/api-keys)

تطبيق Flutter يُدمج هذه القيم في الـ binary النهائي تلقائيًا عند بناء الإصدار.

### ما تم فعله
- أضفنا تعليقًا مفصلًا في `firebase_options.dart` يشرح الفرق بين client config والـ secrets.
- أنشأنا `docs/FIREBASE_SECURITY.md` يوثق:
  - ما هو عام (client config) وما هو سر (Admin SDK key)
  - Firebase Security Rules الموصى بها
  - Admin Custom Claims setup
  - إعداد Firebase في Dev/CI/Production

### ما يجب بقاؤه خارج Git (موجود في `.gitignore`)
- `android/app/google-services.json` ← موجود في `.gitignore` ✅
- `kayan-release.jks` ← موجود في `.gitignore` ✅
- `local.properties` ← موجود في `.gitignore` ✅

**لا حاجة لحذف `firebase_options.dart` من Git.**

---

## 3. مصادقة الإدارة

### المشكلة
`AdminDataService.login()` يقبل `'kayan@admin'` بدون فحص البيئة — يمكن استخدامه في Production.

### الحل المطبَّق
أضفنا guard في `admin_data_service.dart`:

```dart
static bool get isDemoAuthAllowed => AppConfig.useMockData;

Future<bool> login(String username, String password) async {
  // Demo credentials are disabled in production
  if (!AppConfig.useMockData) return false;
  if (username == 'admin' && password == 'kayan@admin') { ... }
}
```

عندما يكون `KAYAN_USE_MOCK_DATA=false` (الإنتاج):
- `isDemoAuthAllowed` يُعيد `false`
- `login()` يُعيد `false` فورًا بصرف النظر عن الكلمة السرية
- يجب تفعيل `KAYAN_USE_FIREBASE_AUTH=true` وإعداد Firebase Custom Claims

**اختُبر:** `test/admin_auth_guard_test.dart` — 7 اختبارات.

---

## 4. تكاملات الموردين

لم يتغير شيء في الكود — الحالة الصحيحة موثقة بوضوح:

| المورد | الحالة | ملاحظة |
|-------|--------|--------|
| ركن التطور | 🦴 Skeleton + 🔑 Credentials Required | `RuknMockRepository` — يُعيد mock categories، لا API حقيقي |
| تاجر | 🦴 Skeleton + 🔑 Credentials Required | `TaagerMockRepository` — يُعيد قوائم فارغة |
| كيميت | 🦴 Skeleton + 🔑 Credentials Required | `KymeetMockRepository` — categories ثابتة، products فارغة |

**المتطلبات الفعلية للتفعيل:**

```
# ركن التطور
RUKN_API_BASE_URL=...
RUKN_API_KEY=...

# تاجر
TAAGER_API_BASE_URL=https://api.taager.com/v1
TAAGER_API_KEY=...
TAAGER_MERCHANT_ID=...

# كيميت
KYMEET_API_BASE_URL=https://kymeet-perfumes.com/wp-json/wc/v3
KYMEET_API_KEY=...
KYMEET_API_SECRET=...
```

**لا scraping، لا endpoints مخمّنة، لا بيانات وهمية تُعرض كحقيقية.**

---

## 5. لوحة Admin Integration

**الحالة:** `AdminIntegrationScreen` — قراءة فقط ✅ (تصميم صحيح أمنياً)

- تُعرض حالة كل تكامل من `IntegrationRegistry` StateNotifier
- لا تعرض أي مفاتيح سرية
- لا تُظهر Connected إلا بعد `updateStatus(id, IntegrationStatus.connected)` فعلي من Backend
- لا إمكانية تعديل مفاتيح API من الواجهة

**اختُبر:** `test/integration_registry_test.dart` — 7 اختبارات تؤكد عدم وجود أي تكامل بحالة Connected في الحالة الابتدائية.

---

## 6. نتائج الاختبارات الفعلية

### flutter analyze

```
نتيجة: exit code 0 ✅
أخطاء:   0
تحذيرات: 0
info:    246 (كلها deprecated_member_use — موجودة قبل هذا الـ PR)
```

### flutter test

```
نتيجة: exit code 0 ✅
إجمالي: 115 tests passed / 0 failed

الجديد في هذا الـ PR:
  currency_display_test.dart       : 23 passed
  admin_auth_guard_test.dart       : 7  passed
  integration_registry_test.dart   : 7  passed
السابقة المحتفَظ بها:
  widget_test, route_guards, mock_services, design_widgets, cta_button: 78 passed
```

---

## 7. ما تم تنفيذه واختباره

| البند | الحالة |
|------|--------|
| إزالة SAR الثابت من 6 شاشات | ✅ منفَّذ ومختبر |
| `ProductCardModel.currency` field | ✅ منفَّذ ومختبر |
| `KayanCountries.formatPrice()` / `currencyByCode()` | ✅ منفَّذ ومختبر |
| `_CountrySelectorRow` في shop home | ✅ منفَّذ |
| حماية Demo Auth في Production | ✅ منفَّذ ومختبر |
| `docs/FIREBASE_SECURITY.md` | ✅ منفَّذ |
| تعليق توضيحي في `firebase_options.dart` | ✅ منفَّذ |
| اختبارات العملات (23) | ✅ |
| اختبارات Admin Auth Guard (7) | ✅ |
| اختبارات Integration Registry (7) | ✅ |

---

## 8. ما لا يزال Skeleton أو يحتاج Credentials

| العنصر | السبب |
|--------|-------|
| Rukn El Tatawer API | لم تُوفَّر credentials من صاحب الموقع |
| Taager API | يحتاج TAAGER_API_KEY + TAAGER_MERCHANT_ID |
| KYMEET WooCommerce | يحتاج KYMEET_API_KEY + KYMEET_API_SECRET |
| Firebase Auth الحقيقي | يحتاج `KAYAN_USE_FIREBASE_AUTH=true` وإعداد Custom Claims |
| تحويل العملات | مقصود عدم التنفيذ — لا يوجد مزود تحويل موثوق |
| حفظ تفضيل الدولة عبر الجلسات | يحتاج `LocalStorageService` integration |

---

## 9. مخاطر أمنية متبقية

### 🟢 تم حلها في هذا الـ PR
- Demo admin password تعمل في production ← **تم إصلاحها**
- أسعار SAR ثابتة تظهر لمستخدمي دول أخرى ← **تم إصلاحها**

### 🟡 موجودة ومعروفة (ليست أخطاء)
- `firebase_options.dart` في git ← **مقصود** (client config عامة، موثقة الآن)
- Demo credentials في الكود ← **مقبولة** للـ dev/mock mode فقط، محمية بـ guard

### 🔴 تحتاج معالجة قبل الإنتاج
- Firebase Security Rules لم تُطبَّق بعد في Firebase Console
- Firebase Custom Claims لـ admin role لم تُضبط بعد
- `AppConfig.useMockData` يحتاج `--dart-define=KAYAN_USE_MOCK_DATA=false` في CI/CD build

---

## 10. هل PR جاهز للدمج؟

**نعم — PR #59 جاهز للدمج** بالشروط التالية:

| الشرط | الحالة |
|-------|--------|
| `flutter analyze --no-fatal-infos` → exit 0 | ✅ |
| `flutter test` → 115/115 passed | ✅ |
| لا API keys في الكود | ✅ |
| Bottom nav مستقل لكل قسم | ✅ |
| أسعار متعددة العملات (بدون تحويل وهمي) | ✅ |
| حماية Demo Admin من Production | ✅ |
| توثيق Firebase | ✅ |

---

## 11. هل التطبيق جاهز للإنتاج؟

**لا — لأسباب محددة قابلة للجدولة:**

1. **Firebase Auth الحقيقي** (`KAYAN_USE_FIREBASE_AUTH=true`) لم يُختبر بعد.
2. **Firebase Security Rules** لم تُطبَّق في Firebase Console.
3. **Rukn / Taager / KYMEET credentials** لم تُوفَّر — المتجر سيظهر فارغًا.
4. **`KAYAN_USE_MOCK_DATA=false`** يحتاج إعدادًا في CI/CD pipeline قبل أي إصدار للإنتاج.

بعد توفير هذه المتطلبات الأربعة وإجراء اختبار قبول (UAT) على بيئة Staging، يصبح التطبيق جاهزًا للإنتاج.

---

*تقرير تلقائي — Cursor Cloud Agent — PR #59 Remediation — 2026-12-19*
