// Language & region — matches design/html/02-language-region.html
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/kayan_design_tokens.dart';
import '../../../../routing/app_routes.dart';
import '../../../../shared/providers/locale_provider.dart';
import '../../../../shared/services/local_storage_service.dart';
import '../../../../shared/widgets/design/kayan_entry_widgets.dart';

class LanguageRegionScreen extends ConsumerStatefulWidget {
  const LanguageRegionScreen({super.key});

  @override
  ConsumerState<LanguageRegionScreen> createState() => _LanguageRegionScreenState();
}

class _LanguageRegionScreenState extends ConsumerState<LanguageRegionScreen> {
  bool _isArabic = true;
  final String _countryCode = 'EG';

  Future<void> _continue() async {
    if (_isArabic) {
      ref.read(localeProvider.notifier).setArabic();
    } else {
      ref.read(localeProvider.notifier).setEnglish();
    }
    await LocalStorageService.saveLanguageRegion(
      languageCode: _isArabic ? 'ar' : 'en',
      countryCode: _countryCode,
    );
    if (mounted) context.go(AppRoutes.onboarding);
  }

  @override
  Widget build(BuildContext context) {
    return KayanEntryScaffold(
      smallHero: true,
      heroHeight: 200,
      hero: Padding(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Align(alignment: Alignment.center, child: KayanBrandLogo(size: 72)),
            const SizedBox(height: 14),
            KayanEntryTitle(
              before: _isArabic ? 'اختر ' : 'Choose ',
              highlight: _isArabic ? 'لغتك' : 'your language',
            ),
            const SizedBox(height: 6),
            Text(
              _isArabic ? '🇪🇬  مصر — Egypt I.E.A.' : '🇪🇬  Egypt — I.E.A.',
              style: KayanDesignTokens.cairo(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: KayanDesignTokens.goldLight,
              ),
            ),
          ],
        ),
      ),
      sheet: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          KayanLangToggle(
            isArabic: _isArabic,
            onChanged: (ar) => setState(() => _isArabic = ar),
          ),
          const SizedBox(height: 32),
          const Spacer(),
          KayanCtaButton(
            label: _isArabic ? 'متابعة' : 'Continue',
            onPressed: _continue,
            trailingIcon: Icons.arrow_back_ios_new_rounded,
          ),
        ],
      ),
    );
  }
}
