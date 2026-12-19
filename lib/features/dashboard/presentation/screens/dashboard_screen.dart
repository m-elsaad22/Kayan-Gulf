// Super-app hub — matches design/html/07-dashboard-1.html
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/kayan_design_tokens.dart';
import '../../../../routing/app_routes.dart';
import '../../../../shared/providers/locale_provider.dart';
import '../../../../shared/widgets/design/kayan_design_widgets.dart';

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
                  padding: const EdgeInsets.fromLTRB(24, 30, 24, 100),
                  physics: const BouncingScrollPhysics(),
                  children: [
                    KayanHubCard(
                      title: ar ? 'ركن التطور' : 'Rukn El Tatawer',
                      titleEn: 'RUKN EL TATAWER',
                      badgeLabel: ar
                          ? 'تطبيق KAYAN • قسم الخدمات المنزلية'
                          : 'KAYAN • Home Services',
                      badgeIcon: Icons.home_rounded,
                      description: ar
                          ? 'خدمات منزلية متكاملة بأيدي فنيين محترفين'
                          : 'Complete home services by professional technicians',
                      subtitle: ar
                          ? 'خدمات منزلية متكاملة بأيدي فنيين محترفين'
                          : 'Complete home services by professional technicians',
                      tags: ar
                          ? ['كشف تسربات', 'عزل أسطح', 'صيانة عامة', 'تكييف وكهرباء']
                          : ['Leaks', 'Insulation', 'Maintenance', 'A/C & Electric'],
                      ctaLabel: ar ? 'اكتشف الآن' : 'Explore Now',
                      gradient: KayanDesignTokens.hubServices,
                      icon: Icons.home_repair_service_rounded,
                      imagePath: 'assets/images/hub_services.png',
                      onTap: () => context.go(AppRoutes.services),
                    ),
                    KayanHubCard(
                      title: ar ? 'كيان ماركت' : 'Kayan Market',
                      titleEn: 'KAYAN MARKET • E-COMMERCE',
                      badgeLabel: ar
                          ? 'تطبيق KAYAN • قسم التسوق الإلكتروني'
                          : 'KAYAN • E-Commerce',
                      badgeIcon: Icons.shopping_cart_rounded,
                      description: ar
                          ? 'كل ما تحتاجه من منتجات وعروض في مكان واحد'
                          : 'Everything you need — products and deals in one place',
                      subtitle: ar
                          ? 'كل ما تحتاجه من منتجات وعروض في مكان واحد'
                          : 'Everything you need — products and deals in one place',
                      tags: ar
                          ? ['إلكترونيات', 'أزياء وموضة', 'مستلزمات منزلية', 'عروض حصرية']
                          : ['Electronics', 'Fashion', 'Home Goods', 'Exclusive Deals'],
                      ctaLabel: ar ? 'تسوق الآن' : 'Shop Now',
                      gradient: KayanDesignTokens.hubShop,
                      icon: Icons.shopping_bag_rounded,
                      imagePath: 'assets/images/hub_shop.png',
                      onTap: () => context.go(AppRoutes.shop),
                    ),
                    KayanHubCard(
                      title: ar ? 'كيان سوق' : 'Kayan Souq',
                      titleEn: 'KAYAN SOUQ • CLASSIFIED ADS',
                      badgeLabel: ar
                          ? 'تطبيق KAYAN • قسم الإعلانات المبوبة'
                          : 'KAYAN • Classified Ads',
                      badgeIcon: Icons.campaign_rounded,
                      description: ar
                          ? 'سيارات وعقارات ووظائف ومنتجات للبيع والشراء'
                          : 'Cars, real estate, jobs and products to buy & sell',
                      subtitle: ar
                          ? 'سيارات وعقارات ووظائف ومنتجات للبيع والشراء'
                          : 'Cars, real estate, jobs and products to buy & sell',
                      tags: ar
                          ? ['سيارات', 'عقارات', 'وظائف', 'بيع وشراء']
                          : ['Cars', 'Real Estate', 'Jobs', 'Buy & Sell'],
                      ctaLabel: ar ? 'أعلن الآن' : 'Post Ad',
                      gradient: KayanDesignTokens.hubClassifieds,
                      icon: Icons.apartment_rounded,
                      imagePath: 'assets/images/hub_classifieds.png',
                      onTap: () => context.go(AppRoutes.classifieds),
                    ),
                    KayanHubCard(
                      title: ar ? 'كيان إكسبريس' : 'Kayan Express',
                      titleEn: 'KAYAN EXPRESS • FAST DELIVERY',
                      badgeLabel: ar
                          ? 'تطبيق KAYAN • قسم التوصيل السريع'
                          : 'KAYAN • Fast Delivery',
                      badgeIcon: Icons.delivery_dining_rounded,
                      description: ar
                          ? 'بقالة وصيدليات ومطاعم وتوصيل حتى باب بيتك'
                          : 'Groceries, pharmacies, restaurants delivered to your door',
                      subtitle: ar
                          ? 'بقالة وصيدليات ومطاعم وتوصيل حتى باب بيتك'
                          : 'Groceries, pharmacies, restaurants delivered to your door',
                      tags: ar
                          ? ['مطاعم', 'بقالة', 'صيدليات', 'طرود']
                          : ['Restaurants', 'Grocery', 'Pharmacy', 'Parcels'],
                      ctaLabel: ar ? 'اطلب الآن' : 'Order Now',
                      gradient: KayanDesignTokens.hubOrders,
                      icon: Icons.lunch_dining_rounded,
                      imagePath: 'assets/images/hub_delivery.png',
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
