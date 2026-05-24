import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../providers/tutor_provider.dart';
import '../../../theme/parifiq_theme.dart';

class EarningsScreen extends ConsumerWidget {
  const EarningsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final earnings = ref.watch(tutorEarningsProvider);

    return Scaffold(
      backgroundColor: PQTheme.lightBg,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _buildHeader(context)),
            SliverToBoxAdapter(child: _buildPayoutCard(earnings)),
            SliverToBoxAdapter(child: _buildRevenueShare()),
            SliverToBoxAdapter(child: _buildMonthlyBreakdown(earnings)),
            SliverToBoxAdapter(child: _buildTaxDocuments()),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Wallet & Earnings', style: AppTextStyles.headlineLarge),
                Text('Teacher Partner Program', style: AppTextStyles.bodySmall.copyWith(color: PQTheme.vvPrimary)),
              ],
            ),
          ),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.surface,
              shape: BoxShape.circle,
              border: Border.all(color: PQTheme.lightBorder),
            ),
            child: const Icon(Icons.settings_outlined, size: 20, color: PQTheme.vvMid),
          ),
        ],
      ),
    );
  }

  Widget _buildPayoutCard(earnings) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: PQTheme.navy,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'AVAILABLE FOR PAYOUT',
                    style: AppTextStyles.overline.copyWith(color: Colors.white.withOpacity(0.5)),
                  ),
                ),
                const Text(
                  'S',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              '\$${earnings.availableForPayout.toStringAsFixed(2)}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 36,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: PQTheme.vvPrimary,
                borderRadius: BorderRadius.circular(26),
              ),
              child: const Center(
                child: Text(
                  'Withdraw Funds',
                  style: TextStyle(
                    color: PQTheme.darkBg,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRevenueShare() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: PQTheme.lightBorder),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text('Revenue Share', style: AppTextStyles.headlineSmall),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: PQTheme.vvPale,
                    border: Border.all(color: PQTheme.vvSoft),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text('80/20 Split', style: AppTextStyles.labelMedium.copyWith(fontWeight: FontWeight.w600, color: PQTheme.vvDeep)),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Progress bar
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: 0.80,
                backgroundColor: PQTheme.vvSoft,
                valueColor: const AlwaysStoppedAnimation(PQTheme.vvPrimary),
                minHeight: 8,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Row(
                  children: [
                    Container(width: 8, height: 8, decoration: const BoxDecoration(color: PQTheme.vvPrimary, shape: BoxShape.circle)),
                    const SizedBox(width: 6),
                    Text('Your Share (80%)', style: AppTextStyles.caption),
                  ],
                ),
                const Spacer(),
                Row(
                  children: [
                    Container(width: 8, height: 8, decoration: const BoxDecoration(color: PQTheme.vvSoft, shape: BoxShape.circle)),
                    const SizedBox(width: 6),
                    Text('Platform (20%)', style: AppTextStyles.caption),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMonthlyBreakdown(earnings) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Monthly Breakdown', style: AppTextStyles.headlineMedium),
          const SizedBox(height: 16),
          Container(
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: PQTheme.lightBorder),
            ),
            child: Column(
              children: [
                _BreakdownRow(
                  icon: Icons.people_outline,
                  iconColor: AppColors.accent,
                  iconBg: PQTheme.cyanBg,
                  title: 'Subscribers',
                  subtitle: '${earnings.activeSubscribers} active students',
                  grossAmount: '+\$${earnings.subscriberRevenue.toStringAsFixed(0)}',
                  netAmount: 'Net \$${(earnings.subscriberRevenue * 0.8).toStringAsFixed(0)}',
                  isLast: false,
                ),
                _BreakdownRow(
                  icon: Icons.videocam_outlined,
                  iconColor: PQTheme.vvPrimary,
                  iconBg: PQTheme.vvMist,
                  title: '1-on-1 Sessions',
                  subtitle: '${earnings.sessionsThisMonth} hours this month',
                  grossAmount: '+\$${earnings.sessionRevenue.toStringAsFixed(0)}',
                  netAmount: 'Net \$${(earnings.sessionRevenue * 0.8).toStringAsFixed(0)}',
                  isLast: false,
                ),
                _BreakdownRow(
                  icon: Icons.description_outlined,
                  iconColor: const Color(0xFFEA580C),
                  iconBg: PQTheme.amberBg,
                  title: 'Resource Sales',
                  subtitle: 'Calculus PDF Guide',
                  grossAmount: '+\$${earnings.resourceRevenue.toStringAsFixed(0)}',
                  netAmount: 'Net \$${(earnings.resourceRevenue * 0.8).toStringAsFixed(0)}',
                  isLast: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTaxDocuments() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: PQTheme.lightBorder),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: PQTheme.cyanBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.description_outlined, color: PQTheme.cyan, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Tax Documents Ready', style: AppTextStyles.titleLarge),
                  Text('Download your 1099-K for last year.', style: AppTextStyles.caption),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 14, color: PQTheme.vvMid),
          ],
        ),
      ),
    );
  }
}

class _BreakdownRow extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final String title;
  final String subtitle;
  final String grossAmount;
  final String netAmount;
  final bool isLast;

  const _BreakdownRow({
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.title,
    required this.subtitle,
    required this.grossAmount,
    required this.netAmount,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(12)),
                child: Icon(icon, color: iconColor, size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppTextStyles.titleLarge),
                    Text(subtitle, style: AppTextStyles.caption),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    grossAmount,
                    style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.w700),
                  ),
                  Text(
                    netAmount,
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.success,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        if (!isLast) const Divider(height: 1, indent: 16, endIndent: 16, color: PQTheme.lightBorder),
      ],
    );
  }
}
