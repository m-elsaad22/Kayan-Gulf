// Profile home — light design (13-profile.html)
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/kayan_design_tokens.dart';
import '../../../../routing/app_routes.dart';
import '../../../../shared/providers/auth_provider.dart';
import '../../../../shared/providers/locale_provider.dart';
import '../../../../shared/services/local_storage_service.dart';
import '../../../../shared/widgets/design/kayan_design_widgets.dart';
import '../../../../shared/widgets/design/kayan_entry_widgets.dart';
import '../widgets/kayan_profile_widgets.dart';

class ProfileHomeScreen extends ConsumerWidget {
  const ProfileHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ar = ref.watch(isArabicProvider);
    final authState = ref.watch(authStateProvider);
    final isLoggedIn = authState.isAuthenticated;
    final name  = isLoggedIn ? (LocalStorageService.userName ?? '') : '';
    final phone = isLoggedIn ? (LocalStorageService.userPhone ?? '') : '';

    return Scaffold(
      backgroundColor: KayanDesignTokens.bg,
      body: Column(
        children: [
          KayanSectionHero(
            title: ar ? 'حسابي' : 'My account',
            variant: KayanSectionHeroVariant.blue,
            leading: const SizedBox(width: 38),
            trailing: KayanHeroIconButton(icon: Icons.settings_outlined, onTap: () => context.push(AppRoutes.settings)),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(24, 18, 24, 100),
              children: [
                // User card
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: KayanDesignTokens.border),
                    boxShadow: KayanDesignTokens.shadowS,
                  ),
                  child: isLoggedIn
                      ? Row(
                          children: [
                            Container(
                              width: 64,
                              height: 64,
                              decoration: const BoxDecoration(gradient: KayanDesignTokens.gradBlue, shape: BoxShape.circle),
                              alignment: Alignment.center,
                              child: Text(
                                name.isNotEmpty ? name.trim()[0].toUpperCase() : '؟',
                                style: KayanDesignTokens.cairo(fontSize: 24, fontWeight: FontWeight.w900, color: Colors.white),
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(name, style: KayanDesignTokens.cairo(fontSize: 17, fontWeight: FontWeight.w900, color: KayanDesignTokens.kBlueDeep)),
                                  if (phone.isNotEmpty) Text(phone, style: KayanDesignTokens.cairo(fontSize: 12, color: KayanDesignTokens.muted)),
                                ],
                              ),
                            ),
                          ],
                        )
                      : Column(
                          children: [
                            Container(
                              width: 72,
                              height: 72,
                              decoration: const BoxDecoration(gradient: KayanDesignTokens.gradBlue, shape: BoxShape.circle),
                              alignment: Alignment.center,
                              child: const Icon(Icons.person_outline_rounded, color: Colors.white, size: 36),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              ar ? 'أنت تتصفح كضيف' : 'You are browsing as a guest',
                              style: KayanDesignTokens.cairo(fontSize: 15, fontWeight: FontWeight.w700, color: KayanDesignTokens.kBlueDeep),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              ar ? 'سجّل دخولك للاستمتاع بكامل المميزات' : 'Sign in to enjoy all features',
                              style: KayanDesignTokens.cairo(fontSize: 12, color: KayanDesignTokens.muted),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 12),
                            KayanCtaButton(
                              label: ar ? 'تسجيل الدخول' : 'Sign in',
                              trailingIcon: Icons.login_rounded,
                              onPressed: () => context.go(AppRoutes.login),
                            ),
                          ],
                        ),
                ),
                const SizedBox(height: 20),
                _MenuSection(
                  ar: ar,
                  title: ar ? 'المتجر' : 'Store',
                  children: [
                    KayanProfileMenuTile(icon: Icons.receipt_long_outlined, title: ar ? 'طلباتي' : 'My orders', onTap: () => context.push(AppRoutes.unifiedOrders)),
                    KayanProfileMenuTile(icon: Icons.favorite_border_rounded, title: ar ? 'المفضلة' : 'Favorites', onTap: () => context.push(AppRoutes.favorites)),
                    KayanProfileMenuTile(icon: Icons.location_on_outlined, title: ar ? 'عناويني' : 'My addresses', onTap: () => context.push(AppRoutes.addresses)),
                  ],
                ),
                _MenuSection(
                  ar: ar,
                  title: ar ? 'الدعم' : 'Support',
                  children: [
                    KayanProfileMenuTile(icon: Icons.notifications_none_rounded, title: ar ? 'الإشعارات' : 'Notifications', onTap: () => context.push(AppRoutes.notifications)),
                    KayanProfileMenuTile(icon: Icons.help_outline_rounded, title: ar ? 'المساعدة' : 'Help', onTap: () => context.push(AppRoutes.helpSupport)),
                    KayanProfileMenuTile(icon: Icons.info_outline_rounded, title: ar ? 'عن KYMEET' : 'About KYMEET', onTap: () => context.push(AppRoutes.aboutKayan)),
                  ],
                ),
                if (isLoggedIn) ...[
                  const SizedBox(height: 8),
                  KayanCtaButton(
                    label: ar ? 'تسجيل الخروج' : 'Log out',
                    trailingIcon: Icons.logout_rounded,
                    variant: KayanCtaVariant.blue,
                    onPressed: () => _confirmLogout(context, ref, ar),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _confirmLogout(BuildContext context, WidgetRef ref, bool ar) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(ar ? 'تسجيل الخروج؟' : 'Log out?', style: KayanDesignTokens.cairo(fontWeight: FontWeight.w800)),
        content: Text(ar ? 'هل تريد تسجيل الخروج من حسابك؟' : 'Do you want to log out of your account?', style: KayanDesignTokens.cairo()),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(ar ? 'إلغاء' : 'Cancel')),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              ref.read(authStateProvider.notifier).logout();
              context.go(AppRoutes.login);
            },
            child: Text(ar ? 'خروج' : 'Log out', style: const TextStyle(color: KayanDesignTokens.danger)),
          ),
        ],
      ),
    );
  }
}

class _MenuSection extends StatelessWidget {
  const _MenuSection({required this.ar, required this.title, required this.children});

  final bool ar;
  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        KayanSectionHeader(title: title),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: KayanDesignTokens.border),
            boxShadow: KayanDesignTokens.shadowS,
          ),
          child: Column(children: children),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
