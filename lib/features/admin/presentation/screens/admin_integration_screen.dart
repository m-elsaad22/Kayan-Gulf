// KAYAN Admin — Integration Settings Screen
// Shows status of all external API integrations.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/services/api_integration_registry.dart';
import '../../../../core/theme/kayan_design_tokens.dart';
import '../widgets/admin_scaffold.dart';

class AdminIntegrationScreen extends ConsumerWidget {
  const AdminIntegrationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final registry = ref.watch(integrationRegistryProvider);

    return AdminScaffold(
      title: 'إعدادات التكامل',
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // ── Info banner ────────────────────────────────
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF8E1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFFFB300).withValues(alpha: 0.5)),
            ),
            child: Row(
              children: [
                const Icon(Icons.info_outline_rounded,
                    color: Color(0xFFE65100), size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'مفاتيح API تُضاف عبر متغيرات البيئة فقط. لا تُدخل أي مفتاح في هذه الشاشة.',
                    style: KayanDesignTokens.cairo(
                        fontSize: 12,
                        color: const Color(0xFFE65100)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          Text(
            'حالة التكاملات الخارجية',
            style: KayanDesignTokens.cairo(
                fontSize: 16, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),

          ...registry.integrations
              .map((info) => _IntegrationCard(info: info))
              .toList(),

          const SizedBox(height: 24),

          Text(
            'المتطلبات المعلقة',
            style: KayanDesignTokens.cairo(
                fontSize: 16, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),
          _RequirementItem(
            title: 'ركن التطور — API أو صلاحية WordPress',
            detail: 'يتطلب: RUKN_API_BASE_URL + RUKN_API_KEY\nأو: تفويض من مالك الموقع للوصول إلى WooCommerce REST API',
            status: IntegrationStatus.credentialsRequired,
          ),
          _RequirementItem(
            title: 'تاجر — صلاحية حساب التاجر',
            detail: 'يتطلب: TAAGER_API_KEY + TAAGER_MERCHANT_ID\nتواصل مع فريق تاجر للحصول على المفاتيح',
            status: IntegrationStatus.credentialsRequired,
          ),
          _RequirementItem(
            title: 'كيميت — WooCommerce API',
            detail: 'يتطلب: KYMEET_API_KEY + KYMEET_API_SECRET\nمن: kymeet-perfumes.com › WooCommerce › REST API',
            status: IntegrationStatus.credentialsRequired,
          ),
        ],
      ),
    );
  }
}

class _IntegrationCard extends StatelessWidget {
  const _IntegrationCard({required this.info});

  final IntegrationInfo info;

  @override
  Widget build(BuildContext context) {
    final (statusColor, statusLabel, statusIcon) = switch (info.status) {
      IntegrationStatus.connected        => (Colors.green.shade600, 'متصل وجاهز', Icons.check_circle_rounded),
      IntegrationStatus.credentialsRequired => (Colors.orange.shade700, 'بيانات مطلوبة', Icons.lock_outline_rounded),
      IntegrationStatus.error            => (Colors.red.shade600, 'خطأ في الاتصال', Icons.error_outline_rounded),
      IntegrationStatus.disabled         => (KayanDesignTokens.muted, 'معطّل', Icons.block_rounded),
      IntegrationStatus.notConfigured    => (KayanDesignTokens.muted, 'غير مهيأ', Icons.settings_outlined),
    };

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: KayanDesignTokens.border),
        boxShadow: KayanDesignTokens.shadowS,
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        info.nameAr,
                        style: KayanDesignTokens.cairo(
                            fontSize: 15, fontWeight: FontWeight.w700),
                      ),
                      Text(
                        info.nameEn,
                        style: KayanDesignTokens.cairo(
                            fontSize: 12, color: KayanDesignTokens.muted),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(statusIcon, size: 14, color: statusColor),
                      const SizedBox(width: 4),
                      Text(
                        statusLabel,
                        style: KayanDesignTokens.cairo(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: statusColor),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              info.description,
              style: KayanDesignTokens.cairo(
                  fontSize: 12, color: KayanDesignTokens.text2),
            ),
            if (info.website != null) ...[
              const SizedBox(height: 6),
              Text(
                info.website!,
                style: KayanDesignTokens.cairo(
                    fontSize: 11,
                    color: KayanDesignTokens.kBlue),
              ),
            ],
            if (info.lastSyncAt != null) ...[
              const SizedBox(height: 6),
              Text(
                'آخر مزامنة: ${_formatDate(info.lastSyncAt!)}  •  ${info.syncedCount} عنصر',
                style: KayanDesignTokens.cairo(
                    fontSize: 11, color: KayanDesignTokens.muted),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime dt) {
    return '${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}';
  }
}

class _RequirementItem extends StatelessWidget {
  const _RequirementItem({
    required this.title,
    required this.detail,
    required this.status,
  });

  final String title;
  final String detail;
  final IntegrationStatus status;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.orange.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.warning_amber_rounded,
                  color: Colors.orange.shade700, size: 16),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: KayanDesignTokens.cairo(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: Colors.orange.shade800),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            detail,
            style: KayanDesignTokens.cairo(
                fontSize: 12,
                color: Colors.orange.shade900,
                height: 1.6),
          ),
        ],
      ),
    );
  }
}
