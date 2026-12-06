// Shop home — matches design/html/59-sh-dashboard.html
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/theme/kayan_design_tokens.dart';
import '../../../../../features/home/data/models/home_models.dart';
import '../../../../../routing/app_routes.dart';
import '../../../../../shared/providers/locale_provider.dart';
import '../../../../../shared/widgets/design/kayan_design_widgets.dart';
import '../../../product/data/models/product_models.dart';
import '../../../product/presentation/providers/product_providers.dart';

const _shopCategories = [
  (Icons.spa_rounded, 'RAYHAAN', 'RAYHAAN'),
  (Icons.diamond_rounded, 'GISSAH', 'GISSAH'),
  (Icons.local_florist_rounded, 'PARIS CORNER', 'PARIS CORNER'),
  (Icons.water_drop_rounded, 'IBRAQ', 'IBRAQ'),
  (Icons.card_giftcard_rounded, 'هدايا', 'Gifts'),
];

class ShopHomeScreen extends ConsumerWidget {
  const ShopHomeScreen({super.key});

  String _deliveryEta(ProductCardModel product, bool ar) {
    final day = product.id.hashCode.abs() % 3;
    return switch (day) {
      0 => ar ? 'توصيل غداً' : 'Delivery tomorrow',
      1 => ar ? 'توصيل يومين' : 'Delivery in 2 days',
      _ => ar ? 'توصيل ٣ أيام' : 'Delivery in 3 days',
    };
  }

  IconData _productIcon(ProductCardModel product) {
    final icons = [
      Icons.spa_rounded,
      Icons.water_drop_rounded,
      Icons.local_fire_department_rounded,
      Icons.diamond_rounded,
      Icons.card_giftcard_rounded,
    ];
    return icons[product.id.hashCode.abs() % icons.length];
  }

  void _quickAdd(WidgetRef ref, ProductCardModel product) {
    ref.read(cartProvider.notifier).addItem(CartItemModel(
          cartItemId: 'ci-${DateTime.now().millisecondsSinceEpoch}',
          productId: product.id,
          slug: product.slug,
          nameAr: product.nameAr,
          nameEn: product.nameEn,
          imageUrl: product.imageUrl,
          unitPrice: product.price,
          quantity: 1,
          maxStock: product.stock,
        ));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ar = ref.watch(isArabicProvider);
    final productsAsync = ref.watch(productListProvider);

    return Scaffold(
      backgroundColor: KayanDesignTokens.bg,
      body: Column(
        children: [
          _KymeetShopHeader(ar: ar),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(24, 18, 24, 100),
              children: [
                KayanOfferBanner(
                  title: ar ? 'عطور أصيلة بأسعار مميزة' : 'Authentic fragrances, premium prices',
                  subtitle: ar ? 'تشكيلة كيميت الحصرية للعطور الشرقية' : 'KYMEET exclusive oriental collection',
                  gradient: KayanDesignTokens.gradPerfume,
                ),
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => context.push(AppRoutes.shopMyOrders),
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: KayanDesignTokens.border),
                            boxShadow: KayanDesignTokens.shadowS,
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.receipt_long_rounded, color: KayanDesignTokens.oOrange, size: 20),
                              const SizedBox(width: 8),
                              Expanded(child: Text(ar ? 'طلباتي' : 'My orders', style: KayanDesignTokens.cairo(fontWeight: FontWeight.w800, fontSize: 13))),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => context.push(AppRoutes.categories),
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: KayanDesignTokens.border),
                            boxShadow: KayanDesignTokens.shadowS,
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.grid_view_rounded, color: KayanDesignTokens.kBlue, size: 20),
                              const SizedBox(width: 8),
                              Expanded(child: Text(ar ? 'الأقسام' : 'Categories', style: KayanDesignTokens.cairo(fontWeight: FontWeight.w800, fontSize: 13))),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                KayanCategoryPillRow(
                  isArabic: ar,
                  iconGradient: KayanDesignTokens.gradPerfume,
                  items: _shopCategories
                      .map((c) => KayanCategoryPill(icon: c.$1, labelAr: c.$2, labelEn: c.$3))
                      .toList(),
                  onPillTap: (index) => context.push(AppRoutes.categories),
                ),
                const SizedBox(height: 24),
                KayanSectionHeader(
                  title: ar ? 'عطور مختارة لك' : 'Fragrances curated for you',
                  action: ar ? 'عرض الكل' : 'See all',
                  actionColor: KayanDesignTokens.kOrange,
                  onAction: () => context.push(AppRoutes.shopBrowse),
                ),
                const SizedBox(height: 14),
                productsAsync.when(
                  loading: () => const Padding(
                    padding: EdgeInsets.symmetric(vertical: 24),
                    child: Center(child: CircularProgressIndicator()),
                  ),
                  error: (_, __) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    child: Text(
                      ar ? 'تعذّر تحميل المنتجات' : 'Could not load products',
                      textAlign: TextAlign.center,
                      style: KayanDesignTokens.cairo(color: KayanDesignTokens.muted),
                    ),
                  ),
                  data: (products) {
                    final featured = products.take(6).toList();
                    if (featured.isEmpty) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 24),
                        child: Text(
                          ar ? 'لا توجد منتجات حالياً' : 'No products yet',
                          textAlign: TextAlign.center,
                          style: KayanDesignTokens.cairo(color: KayanDesignTokens.muted),
                        ),
                      );
                    }
                    return Column(
                      children: featured.map((product) {
                        final reviews = product.reviewCount >= 1000
                            ? '${(product.reviewCount / 1000).toStringAsFixed(1)}K'
                            : '${product.reviewCount}';
                        return KayanServiceCard(
                          name: ar ? product.nameAr : product.nameEn,
                          rating: product.rating,
                          reviews: reviews,
                          duration: _deliveryEta(product, ar),
                          metaIcon: Icons.spa_rounded,
                          priceLabel: '${product.price.toStringAsFixed(0)} ${ar ? 'ر.س' : 'SAR'}',
                          priceColor: KayanDesignTokens.kOrange,
                          icon: _productIcon(product),
                          accentGradient: KayanDesignTokens.gradPerfume,
                          onTap: () => context.push(AppRoutes.productPath(product.slug)),
                          onAdd: () => _quickAdd(ref, product),
                        );
                      }).toList(),
                    );
                  },
                ),
                const SizedBox(height: 12),
                GestureDetector(
                  onTap: () => context.push(AppRoutes.flashDeals),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: KayanDesignTokens.gradGoldPerfume,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: KayanDesignTokens.shadowS,
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.20),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.local_fire_department_rounded, color: Colors.white, size: 22),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                ar ? 'عروض العطور المميزة' : 'Featured fragrance deals',
                                style: KayanDesignTokens.cairo(fontWeight: FontWeight.w800, color: Colors.white),
                              ),
                              Text(
                                ar ? 'خصومات حصرية على أفخر العطور' : 'Exclusive discounts on luxury scents',
                                style: KayanDesignTokens.cairo(fontSize: 12, color: Colors.white70),
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.arrow_back_ios_new_rounded, size: 14, color: Colors.white70),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _KymeetShopHeader extends StatelessWidget {
  const _KymeetShopHeader({required this.ar});
  final bool ar;

  @override
  Widget build(BuildContext context) {
    final topPad = MediaQuery.paddingOf(context).top + 10;
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(gradient: KayanDesignTokens.gradPerfume),
      child: Stack(
        children: [
          Positioned.fill(
            child: Opacity(
              opacity: 0.10,
              child: CustomPaint(painter: _DotsPainter()),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(16, topPad, 16, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    // Logo
                    Image.asset(
                      'assets/images/kymeet_icon.webp',
                      width: 36,
                      height: 36,
                      errorBuilder: (_, __, ___) => const SizedBox(width: 36),
                    ),
                    const SizedBox(width: 10),
                    // Name always in English
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'KYMEET Perfumes',
                            style: KayanDesignTokens.cairo(
                              fontSize: 16,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            'Egypt I.E.A.',
                            style: KayanDesignTokens.cairo(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: KayanDesignTokens.goldLight,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Notification bell only (no cart icon)
                    KayanHeroIconButton(
                      icon: Icons.notifications_none_rounded,
                      onTap: () => context.push('${AppRoutes.shop}/notifications'),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // Search bar
                GestureDetector(
                  onTap: () => context.push(AppRoutes.search),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.search_rounded, color: Colors.white.withValues(alpha: 0.85), size: 18),
                        const SizedBox(width: 10),
                        Text(
                          ar ? 'ابحث عن منتج...' : 'Search for a product...',
                          style: KayanDesignTokens.cairo(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.white.withValues(alpha: 0.75),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DotsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white;
    const spacing = 18.0;
    for (double x = 0; x < size.width; x += spacing) {
      for (double y = 0; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), 1.2, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
