# KAYAN Super App — Project Audit
**التاريخ:** 2026-12-19  
**نسخة Flutter:** 3.50.3 | Dart 3.14.3  
**الفرع:** cursor/release-apk-obfuscated-527d

---

## 1. الحالة العامة

| الجانب | الحالة |
|--------|--------|
| بناء APK (Android) | ✅ يعمل — v2.2.0 نُشر على GitHub Releases |
| بناء الويب (Chrome) | ✅ يعمل |
| تحليل الكود (`flutter analyze`) | ✅ 0 أخطاء، 251 تحذير info فقط |
| اختبارات الوحدة | ✅ تعمل |
| Firebase / Backend | ⚠️ وهمي — لا يوجد backend حقيقي |
| التكامل مع Taager | 🔴 يتطلب API Key |
| التكامل مع KYMEET | 🔴 يتطلب WooCommerce Key |
| التكامل مع ركن التطور | 🔴 يتطلب API Key |

---

## 2. بنية المشروع

```
lib/
├── core/
│   ├── config/           — Firebase, Maps, Stripe configs
│   ├── data/             — Mock data, local storage
│   ├── providers/        — Riverpod providers
│   ├── services/
│   │   ├── admin_data_service.dart      — Admin CRUD (mock)
│   │   ├── country_currency_service.dart — 8 دول، ISO 4217
│   │   └── api_integration_registry.dart — حالة التكاملات الخارجية
│   └── theme/
│       └── kayan_design_tokens.dart     — Design System tokens
├── features/
│   ├── admin/            — لوحة الإدارة + إعدادات التكامل
│   ├── auth/             — OTP / Skip login
│   ├── classifieds/      — إعلانات مبوبة (KAYAN SOUQ)
│   ├── delivery/         — Coming Soon screen
│   ├── ecommerce/
│   │   └── shop/data/providers/
│   │       └── product_source_providers.dart  — Taager + KYMEET skeletons
│   ├── home/             — Hub / Dashboard
│   ├── onboarding/
│   ├── profile/
│   └── services/
│       └── data/providers/
│           └── rukn_service_provider.dart  — Rukn skeleton
└── routing/
    ├── app_router.dart   — GoRouter (StatefulShellRoute)
    ├── app_routes.dart   — Route constants
    └── main_shell.dart   — Section-specific bottom nav bars
```

---

## 3. نظام الألوان والتصميم

ألوان الأقسام الأربعة (مطابقة للمواصفات):

| القسم | اللون الأساسي | اللون الثانوي | الثابت |
|-------|-------------|-------------|--------|
| خدمات منزلية | `#1555A0` | `#2478C7` | `KayanDesignTokens.svcPrimary` |
| المتجر | `#74152C` | `#A32243` | `KayanDesignTokens.shopPrimary` |
| الإعلانات | `#08794D` | `#159A67` | `KayanDesignTokens.adsPrimary` |
| الطلبات | `#D52B85` | `#ED62A8` | `KayanDesignTokens.ordersPrimary` |

---

## 4. نظام التنقل (Navigation)

### التصميم المُنفَّذ

- **الصفحة الرئيسية (Hub `/home`):** لا يوجد Bottom Navigation — تعرض 4 بطاقات للأقسام
- **قسم الخدمات:** Bottom Nav أزرق — 5 تبويبات (الرئيسية، الفئات، حجوزاتي، المفضلة، ملفي)
- **قسم المتجر:** Bottom Nav عنابي — 5 تبويبات (الرئيسية، الأقسام، البحث، السلة، ملفي)
- **قسم الإعلانات:** Bottom Nav أخضر — 5 تبويبات (الرئيسية، الفئات، أضف إعلان، المحفوظة، ملفي)
- **قسم الطلبات:** Coming Soon screen (وردي) — لا يوجد nav

---

## 5. نظام الدول والعملات

8 دول مدعومة (ISO 3166-1 alpha-2 + ISO 4217):

| الدولة | الرمز | العملة | Taager | KYMEET | ركن التطور |
|--------|-------|--------|--------|--------|-----------|
| مصر | EG | EGP | ✅ | ✅ | ❌ |
| السعودية | SA | SAR | ✅ | ❌ | ✅ |
| الإمارات | AE | AED | ✅ | ❌ | ✅ |
| الكويت | KW | KWD | ✅ | ❌ | ❌ |
| العراق | IQ | IQD | ❌ | ❌ | ❌ |
| عُمان | OM | OMR | ❌ | ❌ | ❌ |
| البحرين | BH | BHD | ❌ | ❌ | ❌ |
| قطر | QA | QAR | ❌ | ❌ | ❌ |

---

## 6. التكاملات الخارجية — المتطلبات المعلقة

### 6.1 ركن التطور (Rukn El Tatawer)
- **الموقع:** https://www.rukn-eltatawer.com/
- **الاستخدام:** خدمات منزلية في المتجر
- **الملف:** `lib/features/services/data/providers/rukn_service_provider.dart`
- **المطلوب:**
  ```
  RUKN_API_BASE_URL=...
  RUKN_API_KEY=...
  RUKN_API_SECRET=...  (إن لزم)
  ```
- **الحالة:** Skeleton جاهز للربط — يستخدم Mock حالياً

### 6.2 تاجر (Taager)
- **الموقع:** https://taager.com/
- **الاستخدام:** منتجات المتجر لمصر والسعودية والإمارات
- **الملف:** `lib/features/ecommerce/shop/data/providers/product_source_providers.dart`
- **المطلوب:**
  ```
  TAAGER_API_BASE_URL=...
  TAAGER_API_KEY=...
  TAAGER_MERCHANT_ID=...
  ```
- **الحالة:** Skeleton جاهز للربط — يُرجع قائمة فارغة حالياً

### 6.3 كيميت للعطور (KYMEET)
- **الموقع:** https://kymeet-perfumes.com/
- **الاستخدام:** عطور ومنتجات العناية في المتجر (مصر)
- **الملف:** `lib/features/ecommerce/shop/data/providers/product_source_providers.dart`
- **المطلوب:**
  ```
  KYMEET_API_BASE_URL=https://kymeet-perfumes.com/wp-json/wc/v3
  KYMEET_API_KEY=...        (WooCommerce Consumer Key)
  KYMEET_API_SECRET=...     (WooCommerce Consumer Secret)
  ```
- **الحالة:** Skeleton جاهز للربط — يُرجع فئات ثابتة فقط حالياً

---

## 7. الأمان والتوافق

| النقطة | الحالة |
|--------|--------|
| `kayan-release.jks` — غير مُدرج في Git | ✅ |
| كلمة مرور Keystore في `.gitignore` | ✅ |
| `google-services.json` — مُدرج (Firebase config) | ⚠️ يحتوي على API Key — مقبول لتطبيق Android |
| كلمة مرور Admin `'kayan@admin'` مُرمَّزة | ⚠️ للتطوير فقط — استبدل بـ Firebase Auth قبل الإنتاج |
| Credentials التكامل في متغيرات البيئة فقط | ✅ لا يوجد credential في الكود |

---

## 8. المهام القادمة (بعد توفر API Keys)

1. **تفعيل Taager:** استبدال `TaagerMockRepository` بـ `TaagerApiRepository`
2. **تفعيل KYMEET:** استبدال `KymeetMockRepository` بـ `KymeetApiRepository`  
3. **تفعيل ركن التطور:** استبدال `RuknMockRepository` بـ `RuknApiRepository`
4. **Admin Auth:** الانتقال من كلمة المرور الثابتة إلى Firebase Authentication
5. **SafeArea Review:** مراجعة شاملة للـ SafeArea على الأجهزة المختلفة
6. **قسم الإعلانات (KAYAN SOUQ):** اكتمال UI + Firebase storage للصور

---

## 9. المكتبات الرئيسية

| المكتبة | الغرض |
|---------|--------|
| `go_router` | التنقل بين الشاشات |
| `flutter_riverpod` | إدارة الحالة |
| `google_fonts` | خطوط Cairo/Tajawal |
| `cached_network_image` | صور الشبكة |
| `flutter_facebook_auth` | تسجيل الدخول عبر Facebook |
| `geolocator` | الموقع الجغرافي |
| `firebase_core` | Firebase (غير مُهيأ في main.dart) |
