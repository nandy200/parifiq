import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../auth/providers/auth_provider.dart';
import '../../../theme/parifiq_theme.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  final bool isTutor;

  const SettingsScreen({super.key, required this.isTutor});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool _lowLatencyMode = true;
  bool _autoArchive = true;
  bool _newStudentAlerts = true;
  bool _chatMentions = false;
  bool _hasChanges = false;

  void _markChanged() => setState(() => _hasChanges = true);

  Future<void> _signOut() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Sign Out'),
        content: Text(
          'Are you sure you want to sign out?',
          style: AppTextStyles.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.live,
              minimumSize: const Size(80, 40),
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Sign Out'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      await ref.read(authProvider.notifier).signOut();
      if (mounted) context.go('/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PQTheme.lightBg,
      appBar: AppBar(
        title: const Text('Settings'),
        leading: widget.isTutor
            ? null
            : IconButton(
                icon: const Icon(Icons.arrow_back_ios_new, size: 20),
                onPressed: () => context.pop(),
              ),
        actions: [
          if (_hasChanges)
            TextButton(
              onPressed: () {
                setState(() => _hasChanges = false);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Settings saved!'),
                    backgroundColor: AppColors.success,
                  ),
                );
              },
              child: Text(
                'Save',
                style: AppTextStyles.labelLarge.copyWith(color: PQTheme.vvDeep),
              ),
            ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ACCOUNT
            _SectionHeader(label: 'ACCOUNT'),
            _SettingTile(
              icon: Icons.person_outline,
              iconBg: AppColors.accentLight,
              iconColor: AppColors.accent,
              title: widget.isTutor ? 'Pro Tutor Profile' : 'My Profile',
              subtitle: widget.isTutor ? 'Manage your stream identity & bio' : 'Edit your personal info',
              onTap: () {},
            ),
            if (widget.isTutor) ...[
              _SettingTile(
                icon: Icons.account_balance_outlined,
                iconBg: AppColors.successLight,
                iconColor: AppColors.success,
                title: 'Payout Settings',
                subtitle: 'Connected: Stripe · 80% Rev Share',
                onTap: () {},
              ),
              _SettingTile(
                icon: Icons.star_outline,
                iconBg: AppColors.warningLight,
                iconColor: AppColors.warning,
                title: 'Subscription Tier',
                subtitle: '\$14.99/mo standard price',
                onTap: () => context.push('/subscription-tiers'),
              ),
            ] else ...[
              _SettingTile(
                icon: Icons.payment_outlined,
                iconBg: AppColors.successLight,
                iconColor: AppColors.success,
                title: 'Payment Methods',
                subtitle: 'Visa ending in 4242',
                onTap: () {},
              ),
              _SettingTile(
                icon: Icons.subscriptions_outlined,
                iconBg: AppColors.accentLight,
                iconColor: AppColors.accent,
                title: 'My Subscriptions',
                subtitle: '3 active subscriptions',
                onTap: () {},
              ),
            ],

            // STREAMING & QUALITY (tutor only)
            if (widget.isTutor) ...[
              _SectionHeader(label: 'STREAMING & QUALITY'),
              _SettingTile(
                icon: Icons.videocam_outlined,
                iconBg: PQTheme.lightBg,
                iconColor: AppColors.primaryText,
                title: 'Output Resolution',
                subtitle: '1080p (60fps) recommended',
                trailing: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: PQTheme.vvDeep,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Text(
                    '1080p',
                    style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700),
                  ),
                ),
                onTap: () {},
              ),
              _SwitchTile(
                icon: Icons.bolt_outlined,
                iconBg: const Color(0xFFFFF7ED),
                iconColor: const Color(0xFFEA580C),
                title: 'Low Latency Mode',
                subtitle: 'Optimized for real-time Q&A',
                value: _lowLatencyMode,
                onChanged: (v) {
                  setState(() => _lowLatencyMode = v);
                  _markChanged();
                },
              ),
              _SwitchTile(
                icon: Icons.save_outlined,
                iconBg: AppColors.accentLight,
                iconColor: AppColors.accent,
                title: 'Auto-Archive Lessons',
                subtitle: 'Save streams for 30 days',
                value: _autoArchive,
                onChanged: (v) {
                  setState(() => _autoArchive = v);
                  _markChanged();
                },
              ),
            ],

            // NOTIFICATIONS
            _SectionHeader(label: 'NOTIFICATIONS'),
            _SwitchTile(
              icon: Icons.notifications_outlined,
              iconBg: AppColors.warningLight,
              iconColor: AppColors.warning,
              title: widget.isTutor ? 'New Student Alerts' : 'New Live Stream Alerts',
              subtitle: widget.isTutor ? 'Push & Email for 1-on-1 bookings' : 'Get notified when tutors go live',
              value: _newStudentAlerts,
              onChanged: (v) {
                setState(() => _newStudentAlerts = v);
                _markChanged();
              },
            ),
            _SwitchTile(
              icon: Icons.alternate_email,
              iconBg: AppColors.accentLight,
              iconColor: AppColors.accent,
              title: 'Chat Mentions',
              subtitle: 'Only notify for @teacher tags',
              value: _chatMentions,
              onChanged: (v) {
                setState(() => _chatMentions = v);
                _markChanged();
              },
            ),

            // SYSTEM
            _SectionHeader(label: 'SYSTEM'),
            _SettingTile(
              icon: Icons.storage_outlined,
              iconBg: PQTheme.lightBg,
              iconColor: AppColors.primaryText,
              title: 'Clear Cache',
              subtitle: '142 MB stored data',
              trailing: GestureDetector(
                onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Cache cleared!'),
                    backgroundColor: AppColors.success,
                  ),
                ),
                child: Text(
                  'Clear',
                  style: AppTextStyles.labelMedium.copyWith(
                    color: AppColors.accent,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              onTap: null,
            ),

            const SizedBox(height: 24),

            // Sign Out
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: GestureDetector(
                onTap: _signOut,
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    color: AppColors.liveLight,
                    borderRadius: BorderRadius.circular(26),
                    border: Border.all(color: AppColors.live.withOpacity(0.3)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.logout, size: 18, color: AppColors.live),
                      const SizedBox(width: 8),
                      Text(
                        'Sign Out',
                        style: AppTextStyles.labelLarge.copyWith(color: AppColors.live),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),
            Center(
              child: Column(
                children: [
                  Text('Parifiq v2.4.0 (Build 893)', style: AppTextStyles.caption),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () {},
                        child: Text(
                          'Terms of Service',
                          style: AppTextStyles.caption.copyWith(
                            color: PQTheme.vvPrimary,
                            decoration: TextDecoration.underline,
                            decorationColor: PQTheme.vvPrimary,
                          ),
                        ),
                      ),
                      Text(' · ', style: AppTextStyles.caption),
                      GestureDetector(
                        onTap: () {},
                        child: Text(
                          'Privacy Policy',
                          style: AppTextStyles.caption.copyWith(
                            color: PQTheme.vvPrimary,
                            decoration: TextDecoration.underline,
                            decorationColor: PQTheme.vvPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String label;

  const _SectionHeader({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
      child: Text(label, style: AppTextStyles.overline.copyWith(color: PQTheme.vvMid)),
    );
  }
}

class _SettingTile extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  const _SettingTile({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    this.trailing,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: PQTheme.lightBorder),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 20, color: iconColor),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTextStyles.titleLarge),
                  Text(subtitle, style: AppTextStyles.caption, maxLines: 1, overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
            trailing ?? (onTap != null
                ? const Icon(Icons.chevron_right, color: PQTheme.vvSoft, size: 20)
                : const SizedBox.shrink()),
          ],
        ),
      ),
    );
  }
}

class _SwitchTile extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _SwitchTile({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: PQTheme.lightBorder),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 20, color: iconColor),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.titleLarge),
                Text(subtitle, style: AppTextStyles.caption, maxLines: 1, overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeTrackColor: PQTheme.vvDeep,
            inactiveTrackColor: PQTheme.vvSoft,
          ),
        ],
      ),
    );
  }
}
