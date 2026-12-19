// KAYAN Super App — Section-Aware Shell
// Each section shows its own themed bottom navigation bar.
// Branch 0 (home) and Branch 1 (delivery/coming-soon) show no bottom nav.
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/theme/kayan_design_tokens.dart';
import 'app_routes.dart';

// ── Tab descriptor ──────────────────────────────────────────────
class _TabItem {
  const _TabItem({
    required this.route,
    required this.label,
    required this.labelAr,
    required this.icon,
    required this.activeIcon,
  });

  final String route;
  final String label;
  final String labelAr;
  final IconData icon;
  final IconData activeIcon;
}

// ── Section bottom-nav configs ──────────────────────────────────

// Branch 2 — SHOP (Burgundy #74152C)
const List<_TabItem> _shopTabs = [
  _TabItem(route: AppRoutes.shop,         label: 'Home',      labelAr: 'الرئيسية',  icon: Icons.storefront_outlined,         activeIcon: Icons.storefront_rounded),
  _TabItem(route: AppRoutes.categories,   label: 'Sections',  labelAr: 'الأقسام',   icon: Icons.grid_view_outlined,          activeIcon: Icons.grid_view_rounded),
  _TabItem(route: AppRoutes.search,       label: 'Search',    labelAr: 'البحث',      icon: Icons.search_outlined,             activeIcon: Icons.search_rounded),
  _TabItem(route: AppRoutes.cart,         label: 'Cart',      labelAr: 'السلة',      icon: Icons.shopping_cart_outlined,      activeIcon: Icons.shopping_cart_rounded),
  _TabItem(route: AppRoutes.profile,      label: 'Profile',   labelAr: 'حسابي',      icon: Icons.person_outline_rounded,      activeIcon: Icons.person_rounded),
];

// Branch 3 — SERVICES (Blue #1555A0)
const List<_TabItem> _servicesTabs = [
  _TabItem(route: AppRoutes.services,          label: 'Home',      labelAr: 'الرئيسية',  icon: Icons.home_outlined,                 activeIcon: Icons.home_rounded),
  _TabItem(route: AppRoutes.serviceCategories, label: 'Categories',labelAr: 'التصنيفات', icon: Icons.grid_view_outlined,            activeIcon: Icons.grid_view_rounded),
  _TabItem(route: AppRoutes.myBookings,         label: 'Bookings',  labelAr: 'حجوزاتي',  icon: Icons.calendar_today_outlined,       activeIcon: Icons.calendar_today_rounded),
  _TabItem(route: AppRoutes.favorites,          label: 'Favorites', labelAr: 'المفضلة',  icon: Icons.bookmark_border_rounded,       activeIcon: Icons.bookmark_rounded),
  _TabItem(route: AppRoutes.profile,            label: 'Profile',   labelAr: 'حسابي',    icon: Icons.person_outline_rounded,        activeIcon: Icons.person_rounded),
];

// Branch 4 — CLASSIFIEDS (Green #08794D)
const List<_TabItem> _classifiedsTabs = [
  _TabItem(route: AppRoutes.classifieds,            label: 'Home',      labelAr: 'الرئيسية',    icon: Icons.home_outlined,              activeIcon: Icons.home_rounded),
  _TabItem(route: AppRoutes.classifiedsCategories,  label: 'Categories',labelAr: 'التصنيفات',   icon: Icons.grid_view_outlined,         activeIcon: Icons.grid_view_rounded),
  _TabItem(route: AppRoutes.postAd,                 label: 'Post Ad',   labelAr: 'أضف إعلاناً', icon: Icons.add_circle_outline_rounded, activeIcon: Icons.add_circle_rounded),
  _TabItem(route: AppRoutes.savedAds,               label: 'Saved',     labelAr: 'المفضلة',      icon: Icons.bookmark_border_rounded,    activeIcon: Icons.bookmark_rounded),
  _TabItem(route: AppRoutes.profile,                label: 'Profile',   labelAr: 'حسابي',        icon: Icons.person_outline_rounded,     activeIcon: Icons.person_rounded),
];

// ── MainShell ───────────────────────────────────────────────────

class MainShell extends ConsumerWidget {
  const MainShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isArabic = Directionality.of(context) == TextDirection.rtl;
    final branch = navigationShell.currentIndex;

    // Which section-specific nav to show
    Widget? bottomNav;
    switch (branch) {
      case 0: // Home/Hub — no bottom nav (standalone hub)
        bottomNav = null;
        break;
      case 1: // Delivery — coming soon, no nav
        bottomNav = null;
        break;
      case 2: // Shop
        bottomNav = _SectionBottomNav(
          tabs: _shopTabs,
          activeColor: KayanDesignTokens.shopPrimary,
          currentRoute: AppRoutes.shop,
          onTap: _shopNavTap(context, branch),
        );
        break;
      case 3: // Services
        bottomNav = _SectionBottomNav(
          tabs: _servicesTabs,
          activeColor: KayanDesignTokens.svcPrimary,
          currentRoute: AppRoutes.services,
          onTap: _servicesNavTap(context, branch),
        );
        break;
      case 4: // Classifieds
        bottomNav = _SectionBottomNav(
          tabs: _classifiedsTabs,
          activeColor: KayanDesignTokens.adsPrimary,
          currentRoute: AppRoutes.classifieds,
          onTap: _classifiedsNavTap(context, branch),
        );
        break;
      case 5: // Profile — simple nav
        bottomNav = _SectionBottomNav(
          tabs: const [
            _TabItem(route: AppRoutes.profile, label: 'Profile', labelAr: 'حسابي', icon: Icons.person_outline_rounded, activeIcon: Icons.person_rounded),
            _TabItem(route: AppRoutes.home, label: 'Hub', labelAr: 'الرئيسية', icon: Icons.apps_rounded, activeIcon: Icons.apps_rounded),
          ],
          activeColor: KayanDesignTokens.kBlue,
          currentRoute: AppRoutes.profile,
          onTap: (idx) {
            if (idx == 1) {
              context.go(AppRoutes.dashboard);
            } else {
              HapticFeedback.selectionClick();
              navigationShell.goBranch(5, initialLocation: false);
            }
          },
        );
        break;
      default:
        bottomNav = null;
    }

    return Scaffold(
      backgroundColor: KayanDesignTokens.bg,
      body: navigationShell,
      bottomNavigationBar: bottomNav,
    );
  }

  // ── Tap handlers per section ──────────────────────────────────

  void Function(int) _shopNavTap(BuildContext context, int branch) {
    return (idx) {
      HapticFeedback.selectionClick();
      switch (idx) {
        case 0: navigationShell.goBranch(2, initialLocation: idx == 0 && branch == 2); break;
        case 1: context.push(AppRoutes.categories); break;
        case 2: context.push(AppRoutes.search); break;
        case 3: context.push(AppRoutes.cart); break;
        case 4: navigationShell.goBranch(5, initialLocation: false); break;
      }
    };
  }

  void Function(int) _servicesNavTap(BuildContext context, int branch) {
    return (idx) {
      HapticFeedback.selectionClick();
      switch (idx) {
        case 0: navigationShell.goBranch(3, initialLocation: idx == 0 && branch == 3); break;
        case 1: context.push(AppRoutes.serviceCategories); break;
        case 2: context.push(AppRoutes.myBookings); break;
        case 3: context.push(AppRoutes.unifiedWishlist); break;
        case 4: navigationShell.goBranch(5, initialLocation: false); break;
      }
    };
  }

  void Function(int) _classifiedsNavTap(BuildContext context, int branch) {
    return (idx) {
      HapticFeedback.selectionClick();
      switch (idx) {
        case 0: navigationShell.goBranch(4, initialLocation: idx == 0 && branch == 4); break;
        case 1: context.push(AppRoutes.classifiedsCategories); break;
        case 2: context.push(AppRoutes.postAd); break;
        case 3: context.push(AppRoutes.savedAds); break;
        case 4: navigationShell.goBranch(5, initialLocation: false); break;
      }
    };
  }
}

// ── Section-aware bottom navigation bar ────────────────────────

class _SectionBottomNav extends StatelessWidget {
  const _SectionBottomNav({
    required this.tabs,
    required this.activeColor,
    required this.currentRoute,
    required this.onTap,
  });

  final List<_TabItem> tabs;
  final Color activeColor;
  final String currentRoute;
  final void Function(int) onTap;

  @override
  Widget build(BuildContext context) {
    final isArabic = Directionality.of(context) == TextDirection.rtl;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: const Border(top: BorderSide(color: KayanDesignTokens.border)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 62,
          child: Row(
            children: List.generate(tabs.length, (index) {
              final tab = tabs[index];
              // "Active" logic: matches if current route starts with tab route
              final isActive = currentRoute.startsWith(tab.route) ||
                  GoRouterState.of(context).uri.path.startsWith(tab.route);
              return Expanded(
                child: _SectionNavItem(
                  tab: tab,
                  isActive: isActive,
                  activeColor: activeColor,
                  isArabic: isArabic,
                  onTap: () => onTap(index),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _SectionNavItem extends StatelessWidget {
  const _SectionNavItem({
    required this.tab,
    required this.isActive,
    required this.activeColor,
    required this.isArabic,
    required this.onTap,
  });

  final _TabItem tab;
  final bool isActive;
  final Color activeColor;
  final bool isArabic;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final label = isArabic ? tab.labelAr : tab.label;
    final color = isActive ? activeColor : KayanDesignTokens.muted;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            height: 3,
            width: isActive ? 22 : 0,
            decoration: BoxDecoration(
              color: activeColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 4),
          Icon(isActive ? tab.activeIcon : tab.icon, size: 22, color: color),
          const SizedBox(height: 2),
          Text(
            label,
            style: KayanDesignTokens.cairo(
              fontSize: 10,
              fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
              color: color,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
