// Profile notifications — light design (15-notifications.html)
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/kayan_design_tokens.dart';
import '../../../../shared/providers/locale_provider.dart';
import '../../../../shared/widgets/design/kayan_design_widgets.dart';

class ProfileNotificationsLightScreen extends ConsumerWidget {
  const ProfileNotificationsLightScreen({super.key});

  static const _items = <(IconData, String, String, String, String, String, String, LinearGradient, bool)>[];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ar = ref.watch(isArabicProvider);

    return Scaffold(
      backgroundColor: KayanDesignTokens.bg,
      body: Column(
        children: [
          KayanSectionHero(
            title: ar ? 'الإشعارات' : 'Notifications',
            variant: KayanSectionHeroVariant.blue,
            leading: KayanHeroIconButton(icon: Icons.arrow_forward_ios_rounded, onTap: () => context.pop()),
          ),
          Expanded(
            child: _items.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.notifications_none_rounded, size: 64, color: KayanDesignTokens.text2.withValues(alpha: 0.4)),
                        const SizedBox(height: 16),
                        Text(
                          ar ? 'لا توجد إشعارات حالياً' : 'No notifications yet',
                          style: KayanDesignTokens.cairo(fontSize: 15, fontWeight: FontWeight.w600, color: KayanDesignTokens.text2),
                        ),
                      ],
                    ),
                  )
                : ListView(
                    padding: const EdgeInsets.fromLTRB(24, 18, 24, 24),
                    children: _items.map((n) {
                      return KayanNotificationItem(
                        icon: n.$1,
                        title: ar ? n.$2 : n.$3,
                        body: ar ? n.$4 : n.$5,
                        time: ar ? n.$6 : n.$7,
                        iconGradient: n.$8,
                        unread: n.$9,
                      );
                    }).toList(),
                  ),
          ),
        ],
      ),
    );
  }
}
