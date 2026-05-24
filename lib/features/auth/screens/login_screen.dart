import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/slideshow_background.dart';
import '../../../theme/parifiq_theme.dart';
import '../providers/auth_provider.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _showPassword = false;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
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
        context.go(next.role == 'tutor' ? '/tutor' : '/student');
      }
      if (next.error != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(next.error!),
            backgroundColor: AppColors.error,
          ),
        );
      }
    });

    return Scaffold(
      body: Stack(
        children: [
          const SlideshowBackground(),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Container(
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // Logo
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: PQTheme.vvDeep,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(Icons.school,
                                color: Colors.white, size: 26),
                          ),
                          const SizedBox(height: 12),
                          Text('Parifiq',
                              style: AppTextStyles.headlineLarge),
                          const SizedBox(height: 4),
                          Text(
                            'The Twitch for Tutors',
                            style: AppTextStyles.bodySmall,
                          ),
                          const SizedBox(height: 28),

                          // Email
                          _LoginField(
                            label: 'Email address',
                            hint: 'email@example.com',
                            icon: Icons.mail_outline,
                            controller: _emailCtrl,
                            keyboardType: TextInputType.emailAddress,
                            validator: (v) {
                              if (v == null || v.isEmpty) {
                                return 'Enter your email';
                              }
                              if (!v.contains('@')) {
                                return 'Enter a valid email';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 14),

                          // Password
                          _PasswordLoginField(
                            controller: _passwordCtrl,
                            show: _showPassword,
                            onToggle: () => setState(
                                () => _showPassword = !_showPassword),
                            validator: (v) =>
                                (v == null || v.length < 6)
                                    ? 'Min. 6 characters'
                                    : null,
                          ),
                          const SizedBox(height: 24),

                          // Log in button
                          AppButton(
                            label: 'Log in',
                            isLoading: auth.isLoading,
                            onTap: _submit,
                            backgroundColor: PQTheme.vvDeep,
                            foregroundColor: Colors.white,
                            borderRadius: 10,
                            height: 46,
                          ),
                          const SizedBox(height: 20),

                          // Divider
                          Row(children: [
                            const Expanded(
                                child: Divider(
                                    thickness: 0.5,
                                    color: Color(0xFFE5E7EB))),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 12),
                              child: Text('or continue with',
                                  style: AppTextStyles.caption),
                            ),
                            const Expanded(
                                child: Divider(
                                    thickness: 0.5,
                                    color: Color(0xFFE5E7EB))),
                          ]),
                          const SizedBox(height: 16),

                          // Social buttons
                          Row(
                            children: [
                              Expanded(
                                child: _SocialBtn(
                                  label: 'Google',
                                  icon: Icons.g_mobiledata,
                                  onTap: () => ref
                                      .read(authProvider.notifier)
                                      .signInWithGoogle(),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: _SocialBtn(
                                    label: 'Apple',
                                    icon: Icons.apple,
                                    onTap: () {}),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: _SocialBtn(
                                    label: 'Outlook',
                                    icon: Icons.mail_outline,
                                    onTap: () {}),
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),

                          // Sign up link
                          GestureDetector(
                            onTap: () => context.go('/onboarding'),
                            child: RichText(
                              text: TextSpan(
                                text: 'New here? ',
                                style: AppTextStyles.bodySmall,
                                children: [
                                  TextSpan(
                                    text: 'Create an account',
                                    style: AppTextStyles.bodySmall.copyWith(
                                      color: PQTheme.vvDeep,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Field widgets ───────────────────────────────────────────────────────────

class _LoginField extends StatelessWidget {
  final String label;
  final String hint;
  final IconData icon;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;

  const _LoginField({
    required this.label,
    required this.hint,
    required this.icon,
    required this.controller,
    this.keyboardType = TextInputType.text,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: AppTextStyles.labelMedium
                .copyWith(fontWeight: FontWeight.w500)),
        const SizedBox(height: 5),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFFD1D5DB)),
            borderRadius: BorderRadius.circular(10),
            color: Colors.white,
          ),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 12, right: 8),
                child: Icon(icon, size: 16, color: PQTheme.vvMid),
              ),
              Expanded(
                child: TextFormField(
                  controller: controller,
                  keyboardType: keyboardType,
                  validator: validator,
                  style: AppTextStyles.bodySmall
                      .copyWith(color: AppColors.primaryText),
                  decoration: InputDecoration(
                    hintText: hint,
                    hintStyle: AppTextStyles.bodySmall,
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding:
                        const EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PasswordLoginField extends StatelessWidget {
  final TextEditingController controller;
  final bool show;
  final VoidCallback onToggle;
  final String? Function(String?)? validator;

  const _PasswordLoginField({
    required this.controller,
    required this.show,
    required this.onToggle,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Password',
            style: AppTextStyles.labelMedium
                .copyWith(fontWeight: FontWeight.w500)),
        const SizedBox(height: 5),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFFD1D5DB)),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              const Padding(
                padding: EdgeInsets.only(left: 12, right: 8),
                child: Icon(Icons.lock_outline,
                    size: 16, color: PQTheme.vvMid),
              ),
              Expanded(
                child: TextFormField(
                  controller: controller,
                  obscureText: !show,
                  validator: validator,
                  style: AppTextStyles.bodySmall
                      .copyWith(color: AppColors.primaryText),
                  decoration: InputDecoration(
                    hintText: '••••••••',
                    hintStyle: AppTextStyles.bodySmall,
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding:
                        const EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              ),
              GestureDetector(
                onTap: onToggle,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Icon(
                    show
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    size: 16,
                    color: PQTheme.vvMid,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SocialBtn extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _SocialBtn({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 9),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: const Color(0xFFD1D5DB)),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 16, color: PQTheme.vvMid),
            const SizedBox(width: 5),
            Text(label,
                style: AppTextStyles.caption.copyWith(
                    color: PQTheme.vvMid,
                    fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}
