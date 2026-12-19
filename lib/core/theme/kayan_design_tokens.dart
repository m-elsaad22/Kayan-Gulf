// Design tokens extracted from design/html/*.html (KAYAN v2 screens)
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Light-first palette matching the HTML screen designs.
abstract final class KayanDesignTokens {
  static const Color kBlue = Color(0xFF0B4F9E);
  static const Color kBlueDeep = Color(0xFF062E63);
  static const Color kBlueLight = Color(0xFF3C86D6);
  static const Color kOrange = Color(0xFFE2801F);
  static const Color kOrangeLight = Color(0xFFF4A94D);
  static const Color kGreen = Color(0xFF1FA073);
  static const Color kGreenLight = Color(0xFF4FC79B);
  static const Color gold = Color(0xFFE3B34A);
  static const Color silver = Color(0xFFB9C3D1);
  static const Color bg = Color(0xFFF5F8FC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color text = Color(0xFF132038);
  static const Color text2 = Color(0xFF4C5A72);
  static const Color muted = Color(0xFF8894A6);
  static const Color border = Color(0xFFE4E9F2);
  static const Color danger = Color(0xFFE2541F);
  static const Color success = Color(0xFF1FA073);

  // Delivery / orders section
  static const Color oOrange = Color(0xFFD87220);
  static const Color oOrangeLight = Color(0xFFFF8636);
  static const Color oGreenOpen = Color(0xFF2ECC71);

  static const double radiusS = 14;
  static const double radiusM = 20;
  static const double radiusL = 28;

  static const LinearGradient gradHero = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF0E5AB0), kBlue, kBlueDeep],
    stops: [0, 0.55, 1],
  );

  static const LinearGradient gradGold = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [gold, Color(0xFFF4CD7E)],
  );

  static const LinearGradient gradBlue = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [kBlue, kBlueLight],
  );

  static const LinearGradient gradOrange = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [kOrange, kOrangeLight],
  );

  static const LinearGradient gradGreen = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [kGreen, kGreenLight],
  );

  static const LinearGradient gradDeliveryOrange = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFA8380F), oOrange],
  );

  // ══════════════════════════════════════════════════════════════
  // SECTION DESIGN TOKENS — Brand colors per section
  // Source: Product spec (prompt Phase 2)
  // ══════════════════════════════════════════════════════════════

  // ── قسم الخدمات المنزلية — أزرق ملكي #1555A0 ─────────────────
  static const Color svcPrimary   = Color(0xFF1555A0); // Brand spec
  static const Color svcSecondary = Color(0xFF2478C7);
  static const Color svcDeep      = Color(0xFF0D3D78);
  static const Color svcLight     = Color(0xFFE8F1FB);
  static const Color svcSurface   = Color(0xFFF0F6FF);
  static const Color svcCard      = Color(0xFFFFFFFF);
  static const Color svcNav       = Color(0xFF1555A0);
  static const LinearGradient svcGradient = LinearGradient(
    begin: Alignment.topLeft, end: Alignment.bottomRight,
    colors: [Color(0xFF0D3D78), svcPrimary, svcSecondary],
    stops: [0.0, 0.5, 1.0],
  );

  // ── قسم المتجر — دم الغزال #74152C ──────────────────────────
  static const Color shopPrimary   = Color(0xFF74152C); // Brand spec
  static const Color shopSecondary = Color(0xFFA32243);
  static const Color shopDeep      = Color(0xFF4A0A18);
  static const Color shopLight     = Color(0xFFFBEEF1);
  static const Color shopSurface   = Color(0xFFFFF5F7);
  static const Color shopCard      = Color(0xFFFFFFFF);
  static const Color shopNav       = Color(0xFF74152C);
  static const LinearGradient shopGradient = LinearGradient(
    begin: Alignment.topLeft, end: Alignment.bottomRight,
    colors: [Color(0xFF4A0A18), shopPrimary, shopSecondary],
    stops: [0.0, 0.5, 1.0],
  );

  // ── قسم الإعلانات — أخضر زمردي #08794D ──────────────────────
  static const Color adsPrimary   = Color(0xFF08794D); // Brand spec
  static const Color adsSecondary = Color(0xFF159A67);
  static const Color adsDeep      = Color(0xFF064A30);
  static const Color adsLight     = Color(0xFFE6F5EF);
  static const Color adsSurface   = Color(0xFFF0FAF5);
  static const Color adsCard      = Color(0xFFFFFFFF);
  static const Color adsNav       = Color(0xFF08794D);
  static const LinearGradient adsGradient = LinearGradient(
    begin: Alignment.topLeft, end: Alignment.bottomRight,
    colors: [Color(0xFF064A30), adsPrimary, adsSecondary],
    stops: [0.0, 0.5, 1.0],
  );

  // ── قسم الطلبات — بينك ملكي #D52B85 ─────────────────────────
  static const Color ordersPrimary   = Color(0xFFD52B85); // Brand spec
  static const Color ordersSecondary = Color(0xFFED62A8);
  static const Color ordersDeep      = Color(0xFF8A1A56);
  static const Color ordersLight     = Color(0xFFFCEAF4);
  static const Color ordersSurface   = Color(0xFFFFF5FB);
  static const Color ordersCard      = Color(0xFFFFFFFF);
  static const Color ordersNav       = Color(0xFFD52B85);
  static const LinearGradient ordersGradient = LinearGradient(
    begin: Alignment.topLeft, end: Alignment.bottomRight,
    colors: [Color(0xFF8A1A56), ordersPrimary, ordersSecondary],
    stops: [0.0, 0.5, 1.0],
  );

  // ── Hub card gradients (banner cards on dashboard) ─────────────
  // خدمات منزلية — أزرق ملكي (Pepsi/Royal Navy)
  static const Color hubServicesDeep  = Color(0xFF0A2A6E);
  static const Color hubServicesMid   = Color(0xFF1040A0);
  static const Color hubServicesLight = Color(0xFF1A5BC8);
  static const LinearGradient hubServices = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [hubServicesDeep, hubServicesMid, hubServicesLight],
    stops: [0.0, 0.5, 1.0],
  );

  // متجر التسوق — دم الغزال الملكي الفاخر (Rich Deep Burgundy)
  static const Color hubShopDeep  = Color(0xFF4A0A18);
  static const Color hubShopMid   = Color(0xFF7A1428);
  static const Color hubShopLight = Color(0xFF9E1E38);
  static const LinearGradient hubShop = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [hubShopDeep, hubShopMid, hubShopLight],
    stops: [0.0, 0.5, 1.0],
  );

  // إعلانات مبوبة — أخضر زمردي
  static const Color hubClassifiedsDeep  = Color(0xFF064A30);
  static const Color hubClassifiedsMid   = Color(0xFF0C6E46);
  static const Color hubClassifiedsLight = Color(0xFF0F8A58);
  static const LinearGradient hubClassifieds = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [hubClassifiedsDeep, hubClassifiedsMid, hubClassifiedsLight],
    stops: [0.0, 0.5, 1.0],
  );

  // توصيل سريع — بينك ملكي (Royal Fuchsia/Magenta)
  static const Color hubOrdersDeep  = Color(0xFF7A0A5A);
  static const Color hubOrdersMid   = Color(0xFFAA1480);
  static const Color hubOrdersLight = Color(0xFFCC1E9A);
  static const LinearGradient hubOrders = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [hubOrdersDeep, hubOrdersMid, hubOrdersLight],
    stops: [0.0, 0.5, 1.0],
  );

  static const LinearGradient secHeroGreen    = hubServices;
  static const LinearGradient secHeroOrange   = hubShop;
  static const LinearGradient secHeroBlue     = hubClassifieds;
  static const LinearGradient secHeroRedOrange = hubOrders;

  static List<BoxShadow> shadowS = [
    BoxShadow(
      color: kBlueDeep.withValues(alpha: 0.08),
      blurRadius: 16,
      offset: const Offset(0, 4),
    ),
  ];

  static List<BoxShadow> shadowM = [
    BoxShadow(
      color: kBlueDeep.withValues(alpha: 0.14),
      blurRadius: 34,
      offset: const Offset(0, 14),
    ),
  ];

  static TextStyle cairo({
    double fontSize = 14,
    FontWeight fontWeight = FontWeight.w600,
    Color color = text,
    double? height,
  }) {
    return GoogleFonts.cairo(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
    );
  }

  /// Parse `#RRGGBB` or `RRGGBB` hex strings into a [Color].
  static Color colorFromHex(String hex, {Color fallback = kBlue}) {
    try {
      final buffer = StringBuffer();
      final cleaned = hex.replaceFirst('#', '');
      if (cleaned.length == 6 || cleaned.length == 7) buffer.write('ff');
      buffer.write(cleaned);
      return Color(int.parse(buffer.toString(), radix: 16));
    } catch (_) {
      return fallback;
    }
  }
}
