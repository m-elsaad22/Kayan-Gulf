// Super-app hub — matches design/html/07-dashboard-1.html
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/kayan_design_tokens.dart';
import '../../../../routing/app_routes.dart';
import '../../../../shared/providers/locale_provider.dart';
import '../../../../shared/widgets/design/kayan_design_widgets.dart' show KayanHeroIconButton;

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ar = ref.watch(isArabicProvider);

    return Scaffold(
      backgroundColor: KayanDesignTokens.bg,
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(24, MediaQuery.paddingOf(context).top + 20, 24, 46),
            decoration: const BoxDecoration(gradient: KayanDesignTokens.gradHero),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    // Logo centered in row
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        'assets/images/kayan_icon.webp',
                        width: 36,
                        height: 36,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) =>
                            const Icon(Icons.apps_rounded, color: Colors.white, size: 36),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      'KAYAN',
                      style: KayanDesignTokens.cairo(
                          fontSize: 18, fontWeight: FontWeight.w900, color: Colors.white),
                    ),
                    const Spacer(),
                    KayanHeroIconButton(
                      icon: Icons.notifications_none_rounded,
                      onTap: () => context.push(AppRoutes.notifications),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  ar ? 'مرحباً بك في' : 'Welcome to',
                  style: KayanDesignTokens.cairo(
                      fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white.withValues(alpha: 0.82)),
                ),
                Text(
                  ar ? 'كيان الخليج' : 'KAYAN Gulf',
                  style: KayanDesignTokens.cairo(
                      fontSize: 24, fontWeight: FontWeight.w900, color: Colors.white),
                ),
                const SizedBox(height: 8),
                Text(
                  ar ? 'اختر عالمك من منصة كيان الشاملة' : 'Choose your world inside the KAYAN super app',
                  style: KayanDesignTokens.cairo(
                      fontSize: 13.5, fontWeight: FontWeight.w600,
                      color: Colors.white.withValues(alpha: 0.82), height: 1.8),
                ),
              ],
            ),
          ),
          Expanded(
            child: Transform.translate(
              offset: const Offset(0, -24),
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                ),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 20, 16, 100),
                  physics: const BouncingScrollPhysics(),
                  children: [
                    _HubImageCard(
                      imagePath: 'assets/images/hub_services.png',
                      fallbackGradient: KayanDesignTokens.hubServices,
                      fallbackIcon: Icons.home_repair_service_rounded,
                      onTap: () => context.go(AppRoutes.services),
                    ),
                    _HubImageCard(
                      imagePath: 'assets/images/hub_shop.png',
                      fallbackGradient: KayanDesignTokens.hubShop,
                      fallbackIcon: Icons.shopping_bag_rounded,
                      onTap: () => context.go(AppRoutes.shop),
                    ),
                    _HubImageCard(
                      imagePath: 'assets/images/hub_classifieds.png',
                      fallbackGradient: KayanDesignTokens.hubClassifieds,
                      fallbackIcon: Icons.apartment_rounded,
                      onTap: () => context.go(AppRoutes.classifieds),
                    ),
                    _HubImageCard(
                      imagePath: 'assets/images/hub_delivery.png',
                      fallbackGradient: KayanDesignTokens.hubOrders,
                      fallbackIcon: Icons.lunch_dining_rounded,
                      onTap: () => context.go(AppRoutes.delivery),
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

/// A full-bleed image card for the hub: image only, no text overlay, no border.
/// Tapping navigates to the section.
class _HubImageCard extends StatelessWidget {
  const _HubImageCard({
    required this.imagePath,
    required this.fallbackGradient,
    required this.fallbackIcon,
    required this.onTap,
  });

  final String imagePath;
  final LinearGradient fallbackGradient;
  final IconData fallbackIcon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 180,
        margin: const EdgeInsets.only(bottom: 14),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image.asset(
            imagePath,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              decoration: BoxDecoration(gradient: fallbackGradient),
              child: Center(
                child: Icon(fallbackIcon, size: 72, color: Colors.white.withValues(alpha: 0.4)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
