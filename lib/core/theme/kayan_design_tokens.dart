// Design tokens — KYMEET Perfumes Edition
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// KYMEET Perfumes — Navy blue & gold palette (Egypt I.E.A.)
abstract final class KayanDesignTokens {
  // Brand navy (primary)
  static const Color kBlue      = Color(0xFF0D1B3E);   // deep navy blue
  static const Color kBlueDeep  = Color(0xFF070E20);   // darkest navy
  static const Color kBlueLight = Color(0xFF1A3060);   // lighter navy
  static const Color kNavyMid   = Color(0xFF162648);   // mid navy

  // Brand gold (accent)
  static const Color kOrange      = Color(0xFFC9A030); // warm KYMEET gold
  static const Color kOrangeLight = Color(0xFFE4C46A); // light gold
  static const Color gold         = Color(0xFFC9A030);
  static const Color goldLight    = Color(0xFFE4C46A);
  static const Color goldDeep     = Color(0xFF9E7920); // deep gold

  // Utility
  static const Color silver  = Color(0xFFB9C3D1);
  static const Color kGreen      = Color(0xFF1FA073);
  static const Color kGreenLight = Color(0xFF4FC79B);

  // Surface & text
  static const Color bg      = Color(0xFFF8F6F2);   // warm off-white
  static const Color surface = Color(0xFFFFFFFF);
  static const Color text    = Color(0xFF0D1B3E);   // navy text
  static const Color text2   = Color(0xFF3A4A66);
  static const Color muted   = Color(0xFF7A8899);
  static const Color border  = Color(0xFFDDE3EE);
  static const Color danger  = Color(0xFFE2541F);
  static const Color success = Color(0xFF1FA073);

  // Delivery / orders section (kept for unused screens)
  static const Color oOrange      = Color(0xFFD87220);
  static const Color oOrangeLight = Color(0xFFFF8636);
  static const Color oGreenOpen   = Color(0xFF2ECC71);

  static const double radiusS = 14;
  static const double radiusM = 20;
  static const double radiusL = 28;

  // ── Gradients ──────────────────────────────────────────────

  /// Primary hero gradient — deep navy
  static const LinearGradient gradHero = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [kBlueDeep, kBlue, kNavyMid],
    stops: [0, 0.55, 1],
  );

  /// Gold shimmer gradient
  static const LinearGradient gradGold = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [goldDeep, gold, goldLight, gold],
    stops: [0, 0.3, 0.7, 1],
  );

  /// Navy-only gradient
  static const LinearGradient gradBlue = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [kBlue, kBlueLight],
  );

  /// Gold-only gradient
  static const LinearGradient gradOrange = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [kOrange, kOrangeLight],
  );

  /// Perfume store main banner gradient — deep navy
  static const LinearGradient gradPerfume = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [kBlueDeep, kBlue, kNavyMid],
    stops: [0, 0.5, 1],
  );

  /// Gold perfume accent gradient
  static const LinearGradient gradGoldPerfume = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [goldDeep, gold, goldLight, gold],
    stops: [0, 0.25, 0.75, 1],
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

  static const LinearGradient hubServices = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xFF0E7A56), kGreen],
  );

  static const LinearGradient hubShop = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [kBlueDeep, kBlue],
  );

  static const LinearGradient hubClassifieds = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [kBlueDeep, kBlue],
  );

  static const LinearGradient hubOrders = gradDeliveryOrange;

  static const LinearGradient secHeroGreen    = hubServices;
  static const LinearGradient secHeroOrange   = hubShop;
  static const LinearGradient secHeroBlue     = hubClassifieds;
  static const LinearGradient secHeroRedOrange = hubOrders;

  static List<BoxShadow> shadowS = [
    BoxShadow(
      color: kBlueDeep.withValues(alpha: 0.14),
      blurRadius: 16,
      offset: const Offset(0, 4),
    ),
  ];

  static List<BoxShadow> shadowM = [
    BoxShadow(
      color: kBlueDeep.withValues(alpha: 0.20),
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
