import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/models/models.dart';
import '../providers/tutor_provider.dart';
import '../../../theme/parifiq_theme.dart';

class SubscriptionTiersScreen extends ConsumerWidget {
  const SubscriptionTiersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tiers = ref.watch(subscriptionTiersProvider);

    return Scaffold(
      backgroundColor: PQTheme.lightBg,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => context.pop(),
        ),
        title: const Text('Subscription Tiers'),
        actions: [
          TextButton(
            onPressed: () {},
            child: Text(
              'Preview',
              style: AppTextStyles.labelLarge.copyWith(color: PQTheme.vvDeep),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(20),
              itemCount: tiers.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, i) => _TierCard(
                tier: tiers[i],
                tierIndex: i,
                onEdit: () => _showEditTierSheet(context, ref, tiers[i]),
                onDelete: () {
                  if (tiers.length > 1) {
                    ref.read(subscriptionTiersProvider.notifier).removeTier(tiers[i].id);
                  }
                },
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: AppButton(
              label: 'Add New Tier',
              variant: AppButtonVariant.outline,
              onTap: () => _showEditTierSheet(context, ref, null),
              icon: const Icon(Icons.add, size: 18),
            ),
          ),
        ],
      ),
    );
  }

  void _showEditTierSheet(BuildContext context, WidgetRef ref, SubscriptionTier? existing) {
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final priceCtrl = TextEditingController(text: existing?.price.toString() ?? '');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: PQTheme.lightCard,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(
          20, 20, 20, MediaQuery.of(ctx).viewInsets.bottom + 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: PQTheme.lightBorder,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              existing == null ? 'Add New Tier' : 'Edit Tier',
              style: AppTextStyles.headlineMedium,
            ),
            const SizedBox(height: 20),
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Tier Name'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: priceCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Monthly Price (\$)',
                prefixText: '\$ ',
              ),
            ),
            const SizedBox(height: 24),
            AppButton(
              label: existing == null ? 'Create Tier' : 'Save Changes',
              onTap: () {
                final price = double.tryParse(priceCtrl.text) ?? 0;
                if (nameCtrl.text.isNotEmpty && price > 0) {
                  if (existing != null) {
                    ref.read(subscriptionTiersProvider.notifier).updateTier(
                      SubscriptionTier(
                        id: existing.id,
                        name: nameCtrl.text,
                        price: price,
                        benefits: existing.benefits,
                      ),
                    );
                  } else {
                    ref.read(subscriptionTiersProvider.notifier).addTier(
                      SubscriptionTier(
                        id: 's_${DateTime.now().millisecondsSinceEpoch}',
                        name: nameCtrl.text,
                        price: price,
                        benefits: ['Access to streams'],
                      ),
                    );
                  }
                  Navigator.pop(ctx);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _TierCard extends StatelessWidget {
  final SubscriptionTier tier;
  final int tierIndex;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  static const _tierColors = [
    Color(0xFF6366F1),
    Color(0xFF0EA5E9),
    Color(0xFFF59E0B),
  ];

  const _TierCard({
    required this.tier,
    required this.tierIndex,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final color = _tierColors[tierIndex % _tierColors.length];

    return Container(
      decoration: BoxDecoration(
        color: PQTheme.lightCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: PQTheme.lightBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Tier header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: color.withOpacity(0.08),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      tier.name[0],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(tier.name, style: AppTextStyles.headlineSmall),
                      Row(
                        children: [
                          Text(
                            '\$${tier.price.toStringAsFixed(2)}',
                            style: AppTextStyles.headlineMedium.copyWith(
                              color: color,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text('/month', style: AppTextStyles.caption),
                        ],
                      ),
                    ],
                  ),
                ),
                PopupMenuButton<String>(
                  icon: const Icon(Icons.more_vert, color: PQTheme.vvMid),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  onSelected: (value) {
                    if (value == 'edit') onEdit();
                    if (value == 'delete') onDelete();
                  },
                  itemBuilder: (_) => [
                    const PopupMenuItem(value: 'edit', child: Text('Edit Tier')),
                    const PopupMenuItem(
                      value: 'delete',
                      child: Text('Delete', style: TextStyle(color: AppColors.error)),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Benefits
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Benefits', style: AppTextStyles.labelMedium.copyWith(fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                ...tier.benefits.map((benefit) => Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        children: [
                          Icon(Icons.check_circle_outline, size: 16, color: color),
                          const SizedBox(width: 8),
                          Text(benefit, style: AppTextStyles.bodySmall),
                        ],
                      ),
                    )),
                const SizedBox(height: 12),
                GestureDetector(
                  onTap: onEdit,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      border: Border.all(color: PQTheme.lightBorder),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text('Edit Tier', style: AppTextStyles.labelMedium),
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
