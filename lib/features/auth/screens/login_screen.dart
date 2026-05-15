import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../providers/auth_provider.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  String _selectedRole = 'student';

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    ref.read(authProvider.notifier).selectRole(_selectedRole);
    await ref.read(authProvider.notifier).signIn(
          email: _emailCtrl.text.trim(),
          password: _passwordCtrl.text,
        );
  }

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authProvider);

    ref.listen(authProvider, (prev, next) {
      if (next.isAuthenticated) {
        if (next.role == 'tutor') {
          context.go('/tutor');
        } else {
          context.go('/student');
        }
      }
      if (next.error != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(next.error!), backgroundColor: AppColors.error),
        );
      }
    });

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // Logo
                Container(
                  width: 72,
                  height: 72,
                  decoration: const BoxDecoration(
                    color: Color(0xFFDEF0F7),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.school, size: 36, color: AppColors.primaryText),
                ),
                const SizedBox(height: 16),
                Text('Parifiq', style: AppTextStyles.displayLarge),
                const SizedBox(height: 6),
                Text(
                  'The Twitch for Tutors',
                  style: AppTextStyles.bodyMedium.copyWith(color: AppColors.secondaryText),
                ),
                const SizedBox(height: 36),

                // Role selection
                Row(
                  children: [
                    Expanded(
                      child: Text('Choose your role', style: AppTextStyles.headlineSmall),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.warningLight,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '80% Earnings',
                        style: AppTextStyles.labelMedium.copyWith(
                          color: AppColors.warning,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(child: _RoleCard(
                      label: 'Student',
                      subtitle: 'I want to learn',
                      icon: Icons.person_outline,
                      isSelected: _selectedRole == 'student',
                      onTap: () => setState(() => _selectedRole = 'student'),
                    )),
                    const SizedBox(width: 12),
                    Expanded(child: _RoleCard(
                      label: 'Tutor',
                      subtitle: 'I want to teach',
                      icon: Icons.help_outline,
                      isSelected: _selectedRole == 'tutor',
                      onTap: () => setState(() => _selectedRole = 'tutor'),
                    )),
                  ],
                ),
                const SizedBox(height: 28),

                // Form fields
                AppTextField(
                  label: 'Full Name',
                  hint: 'Enter your name',
                  controller: _nameCtrl,
                  prefixIcon: const Icon(Icons.person_outline, size: 18),
                ),
                const SizedBox(height: 16),
                AppTextField(
                  label: 'Email Address',
                  hint: 'email@example.com',
                  controller: _emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: const Icon(Icons.mail_outline, size: 18),
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Enter your email';
                    if (!v.contains('@')) return 'Enter a valid email';
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                AppTextField(
                  label: 'Password',
                  hint: '••••••••',
                  controller: _passwordCtrl,
                  isPassword: true,
                  prefixIcon: const Icon(Icons.lock_outline, size: 18),
                  validator: (v) {
                    if (v == null || v.length < 6) return 'Min 6 characters';
                    return null;
                  },
                ),
                const SizedBox(height: 28),

                // Primary CTA
                AppButton(
                  label: 'Get Started',
                  isLoading: auth.isLoading,
                  onTap: _submit,
                ),
                const SizedBox(height: 24),

                // Divider
                Row(children: [
                  const Expanded(child: Divider()),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'OR CONTINUE WITH',
                      style: AppTextStyles.overline,
                    ),
                  ),
                  const Expanded(child: Divider()),
                ]),
                const SizedBox(height: 16),

                // OAuth buttons
                _OAuthButton(
                  label: 'Google',
                  icon: Icons.g_mobiledata,
                  onTap: () => ref.read(authProvider.notifier).signInWithGoogle(),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _OAuthButton(
                        label: 'Outlook',
                        icon: Icons.mail_outline,
                        onTap: () {},
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _OAuthButton(
                        label: 'Apple',
                        icon: Icons.apple,
                        onTap: () {},
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 28),

                Text(
                  'Join 50,000+ educators worldwide',
                  style: AppTextStyles.caption,
                ),
                const SizedBox(height: 8),
                GestureDetector(
                  onTap: () => context.push('/onboarding'),
                  child: RichText(
                    text: TextSpan(
                      text: 'New here? ',
                      style: AppTextStyles.bodySmall,
                      children: [
                        TextSpan(
                          text: 'Create an account',
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.primaryText,
                            fontWeight: FontWeight.w600,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  final String label;
  final String subtitle;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _RoleCard({
    required this.label,
    required this.subtitle,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
          ),
        ),
        child: Column(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: isSelected ? Colors.white24 : AppColors.background,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: isSelected ? Colors.white : AppColors.secondaryText,
                size: 24,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              label,
              style: AppTextStyles.headlineSmall.copyWith(
                color: isSelected ? Colors.white : AppColors.primaryText,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: AppTextStyles.bodySmall.copyWith(
                color: isSelected ? Colors.white70 : AppColors.secondaryText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OAuthButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _OAuthButton({required this.label, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 20, color: AppColors.primaryText),
            const SizedBox(width: 8),
            Text(label, style: AppTextStyles.titleMedium),
          ],
        ),
      ),
    );
  }
}
