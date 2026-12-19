// KAYAN Express — Coming Soon Screen
// قسم الطلبات / التوصيل السريع — قيد التطوير
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/kayan_design_tokens.dart';
import '../../../../routing/app_routes.dart';
import '../../../../shared/providers/locale_provider.dart';

class DeliveryComingSoonScreen extends ConsumerWidget {
  const DeliveryComingSoonScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ar = ref.watch(isArabicProvider);

    return Scaffold(
      backgroundColor: KayanDesignTokens.ordersSurface,
      body: Column(
        children: [
          // ── Header with back-to-hub ─────────────────────
          Container(
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(
                20, MediaQuery.paddingOf(context).top + 16, 20, 24),
            decoration: const BoxDecoration(gradient: KayanDesignTokens.ordersGradient),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => context.go(AppRoutes.dashboard),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.arrow_back_ios_new_rounded,
                        color: Colors.white, size: 18),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        ar ? 'كيان إكسبريس' : 'Kayan Express',
                        style: KayanDesignTokens.cairo(
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                            color: Colors.white),
                      ),
                      Text(
                        ar ? 'التوصيل السريع' : 'Fast Delivery',
                        style: KayanDesignTokens.cairo(
                            fontSize: 12,
                            color: Colors.white.withValues(alpha: 0.8)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ── Coming Soon content ─────────────────────────
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Animated icon
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        gradient: KayanDesignTokens.ordersGradient,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: KayanDesignTokens.ordersPrimary
                                .withValues(alpha: 0.3),
                            blurRadius: 40,
                            offset: const Offset(0, 12),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.delivery_dining_rounded,
                        color: Colors.white,
                        size: 56,
                      ),
                    ),
                    const SizedBox(height: 32),

                    // COMING SOON title
                    Text(
                      'COMING SOON',
                      style: KayanDesignTokens.cairo(
                        fontSize: 28,
                        fontWeight: FontWeight.w900,
                        color: KayanDesignTokens.ordersPrimary,
                        height: 1.2,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      ar ? 'سيتوفر قريباً' : 'Available Soon',
                      style: KayanDesignTokens.cairo(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: KayanDesignTokens.text2,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),

                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: KayanDesignTokens.ordersLight,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                            color: KayanDesignTokens.ordersPrimary
                                .withValues(alpha: 0.2)),
                      ),
                      child: Text(
                        ar
                            ? 'هذا القسم قيد التطوير وسيتم إطلاقه قريباً.\nستتمكن من طلب الطعام والبقالة والصيدليات وأكثر.'
                            : 'This section is under development and will be launched soon.\nYou will be able to order food, groceries, pharmacies and more.',
                        style: KayanDesignTokens.cairo(
                          fontSize: 14,
                          color: KayanDesignTokens.text2,
                          height: 1.8,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Back to hub button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => context.go(AppRoutes.dashboard),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: KayanDesignTokens.ordersPrimary,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          elevation: 0,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.apps_rounded, size: 18),
                            const SizedBox(width: 8),
                            Text(
                              ar ? 'العودة إلى الصفحة الرئيسية' : 'Back to Hub',
                              style: KayanDesignTokens.cairo(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
