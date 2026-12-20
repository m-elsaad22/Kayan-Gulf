// Shop home — matches design/html/59-sh-dashboard.html
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/services/country_currency_service.dart';
import '../../../../../core/theme/kayan_design_tokens.dart';
import '../../../../../features/home/data/models/home_models.dart';
import '../../../../../routing/app_routes.dart';
import '../../../../../shared/providers/locale_provider.dart';
import '../../../../../shared/widgets/design/kayan_design_widgets.dart';
import '../../../product/data/models/product_models.dart';
import '../../../product/presentation/providers/product_providers.dart';

const _shopCategories = [
  (Icons.checkroom_rounded, 'أزياء', 'Fashion'),
  (Icons.smartphone_rounded, 'إلكترونيات', 'Electronics'),
  (Icons.spa_rounded, 'عطور', 'Perfumes'),
  (Icons.diamond_rounded, 'مجوهرات', 'Jewelry'),
  (Icons.ice_skating_rounded, 'أحذية', 'Shoes'),
  (Icons.shopping_bag_rounded, 'حقائب', 'Bags'),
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
      Icons.smartphone_rounded,
      Icons.shopping_bag_rounded,
      Icons.checkroom_rounded,
      Icons.diamond_rounded,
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
          KayanSectionHero(
            title: ar ? 'متجر كيان' : 'KAYAN Shop',
            variant: KayanSectionHeroVariant.orange,
            leading: KayanHeroIconButton(
              icon: Icons.arrow_forward_ios_rounded,
              onTap: () => context.go(AppRoutes.home),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                KayanHeroIconButton(
                  icon: Icons.shopping_cart_outlined,
                  onTap: () => context.push(AppRoutes.shopCart),
                ),
                const SizedBox(width: 8),
                KayanHeroIconButton(
                  icon: Icons.notifications_none_rounded,
                  onTap: () => context.push('${AppRoutes.shop}/notifications'),
                ),
              ],
            ),
            searchHint: ar ? 'ابحث عن منتج...' : 'Search for a product...',
            onSearchTap: () => context.push(AppRoutes.search),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(24, 18, 24, 100),
              children: [
                KayanOfferBanner(
                  title: ar ? 'عروض حصرية حتى 35%' : 'Exclusive deals up to 35%',
                  subtitle: ar ? 'على تشكيلة الصيف الجديدة' : 'On the new summer collection',
                  gradient: KayanDesignTokens.gradOrange,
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
                  iconGradient: KayanDesignTokens.gradOrange,
                  items: _shopCategories
                      .map((c) => KayanCategoryPill(icon: c.$1, labelAr: c.$2, labelEn: c.$3))
                      .toList(),
                  onPillTap: (index) => context.push(AppRoutes.categories),
                ),
                const SizedBox(height: 10),
                _CountrySelectorRow(ar: ar),
                const SizedBox(height: 24),
                KayanSectionHeader(
                  title: ar ? 'منتجات مقترحة لك' : 'Recommended for you',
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
                          metaIcon: Icons.local_shipping_outlined,
                          priceLabel: KayanCountries.formatPrice(product.price, product.currency, arabic: ar),
                          priceColor: KayanDesignTokens.kOrange,
                          icon: _productIcon(product),
                          accentGradient: KayanDesignTokens.gradOrange,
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
                      gradient: KayanDesignTokens.gradBlue,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: KayanDesignTokens.shadowS,
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.flash_on_rounded, color: Colors.white, size: 22),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                ar ? 'عروض البرق' : 'Flash deals',
                                style: KayanDesignTokens.cairo(fontWeight: FontWeight.w800, color: Colors.white),
                              ),
                              Text(
                                ar ? 'خصومات محدودة الوقت' : 'Limited-time discounts',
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

// ── Country / Currency selector row ──────────────────────────
class _CountrySelectorRow extends ConsumerWidget {
  const _CountrySelectorRow({required this.ar});
  final bool ar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(selectedCountryProvider);

    return GestureDetector(
      onTap: () => _showPicker(context, ref, selected),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: KayanDesignTokens.border),
          boxShadow: KayanDesignTokens.shadowS,
        ),
        child: Row(
          children: [
            Text(selected.flagEmoji, style: const TextStyle(fontSize: 18)),
            const SizedBox(width: 8),
            Text(
              ar ? selected.nameAr : selected.nameEn,
              style: KayanDesignTokens.cairo(fontSize: 13, fontWeight: FontWeight.w700),
            ),
            const SizedBox(width: 6),
            Text(
              '· ${selected.currency.code}',
              style: KayanDesignTokens.cairo(fontSize: 12, color: KayanDesignTokens.muted),
            ),
            const Spacer(),
            const Icon(Icons.expand_more_rounded, size: 18, color: KayanDesignTokens.muted),
          ],
        ),
      ),
    );
  }

  void _showPicker(BuildContext context, WidgetRef ref, KayanCountry current) {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => _CountryPickerSheet(
        current: current,
        ar: ar,
        onSelect: (c) {
          ref.read(selectedCountryProvider.notifier).state = c;
          Navigator.of(ctx).pop();
        },
      ),
    );
  }
}

class _CountryPickerSheet extends StatelessWidget {
  const _CountryPickerSheet({
    required this.current,
    required this.ar,
    required this.onSelect,
  });
  final KayanCountry current;
  final bool ar;
  final ValueChanged<KayanCountry> onSelect;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 10),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: KayanDesignTokens.border,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 14),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              ar ? 'اختر دولتك' : 'Select your country',
              style: KayanDesignTokens.cairo(fontSize: 16, fontWeight: FontWeight.w900),
            ),
          ),
          const SizedBox(height: 10),
          ...KayanCountries.all.map((c) {
            final isSelected = c.code == current.code;
            return ListTile(
              leading: Text(c.flagEmoji, style: const TextStyle(fontSize: 22)),
              title: Text(
                ar ? c.nameAr : c.nameEn,
                style: KayanDesignTokens.cairo(
                    fontWeight: isSelected ? FontWeight.w900 : FontWeight.w500),
              ),
              subtitle: Text(
                '${c.currency.code} · ${ar ? c.currency.nameAr : c.currency.symbol}',
                style: KayanDesignTokens.cairo(fontSize: 11, color: KayanDesignTokens.muted),
              ),
              trailing: isSelected
                  ? const Icon(Icons.check_circle_rounded,
                      color: KayanDesignTokens.oOrange)
                  : null,
              onTap: () => onSelect(c),
            );
          }),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
