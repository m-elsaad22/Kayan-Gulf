// About KAYAN — light design (21-about-kayan.html)
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/kayan_design_tokens.dart';
import '../../../../shared/providers/locale_provider.dart';
import '../../../../shared/widgets/design/kayan_design_widgets.dart';

class AboutKayanScreen extends ConsumerWidget {
  const AboutKayanScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ar = ref.watch(isArabicProvider);

    return Scaffold(
      backgroundColor: KayanDesignTokens.bg,
      body: Column(
        children: [
          KayanSectionHero(
            title: ar ? 'عن KYMEET' : 'About KYMEET',
            variant: KayanSectionHeroVariant.blue,
            leading: KayanHeroIconButton(icon: Icons.arrow_forward_ios_rounded, onTap: () => context.pop()),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(24, 18, 24, 24),
              children: [
                Center(
                  child: Image.asset(
                    'assets/images/kymeet_icon.webp',
                    width: 100,
                    height: 100,
                    errorBuilder: (_, __, ___) => Container(
                      width: 100,
                      height: 100,
                      decoration: const BoxDecoration(gradient: KayanDesignTokens.gradBlue, shape: BoxShape.circle),
                      child: const Icon(Icons.local_florist_rounded, color: Colors.white, size: 44),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  ar ? 'KYMEET — للعطور الفاخرة' : 'KYMEET — Luxury Fragrances',
                  textAlign: TextAlign.center,
                  style: KayanDesignTokens.cairo(fontSize: 18, fontWeight: FontWeight.w900, color: KayanDesignTokens.kBlueDeep),
                ),
                const SizedBox(height: 6),
                Text(
                  'Egypt I.E.A.',
                  textAlign: TextAlign.center,
                  style: KayanDesignTokens.cairo(fontSize: 13, fontWeight: FontWeight.w700, color: KayanDesignTokens.gold),
                ),
                const SizedBox(height: 10),
                Text(
                  ar
                      ? 'وجهتك الأولى للعطور الأصيلة في مصر — RAYHAAN وGISSAH وPARIS CORNER وIBRAQ بأسعار حصرية وتوصيل سريع.'
                      : 'Your first destination for authentic fragrances in Egypt — RAYHAAN, GISSAH, PARIS CORNER & IBRAQ at exclusive prices with fast delivery.',
                  textAlign: TextAlign.center,
                  style: KayanDesignTokens.cairo(fontSize: 14, color: KayanDesignTokens.text2, height: 1.8),
                ),
                const SizedBox(height: 20),
                KayanOfferBanner(
                  title: ar ? 'الإصدار 1.0.0' : 'Version 1.0.0',
                  subtitle: ar ? 'صُمم للسوق المصري' : 'Built for the Egyptian market',
                  gradient: KayanDesignTokens.gradGold,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
