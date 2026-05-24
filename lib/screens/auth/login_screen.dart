import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/parifiq_theme.dart';
import '../../widgets/pq_widgets.dart';
import '../../features/auth/providers/auth_provider.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey    = GlobalKey<FormState>();
  final _nameCtrl   = TextEditingController();
  final _emailCtrl  = TextEditingController();
  final _passCtrl   = TextEditingController();
  String _role      = 'student';

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    ref.read(authProvider.notifier).selectRole(_role);
    await ref.read(authProvider.notifier).signIn(
          email: _emailCtrl.text.trim(),
          password: _passCtrl.text,
        );
  }

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authProvider);

    ref.listen(authProvider, (_, next) {
      if (next.isAuthenticated) {
        context.go(next.role == 'tutor' ? '/tutor-studio' : '/home');
      }
      if (next.error != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(next.error!,
                style: GoogleFonts.spaceGrotesk(color: Colors.white)),
            backgroundColor: PQTheme.red,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)),
          ),
        );
      }
    });

    return Scaffold(
      backgroundColor: PQTheme.lightBg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                _buildLogo(),
                const SizedBox(height: 36),
                _buildRoleSelector(),
                const SizedBox(height: 28),
                _buildFields(),
                const SizedBox(height: 28),
                PQPrimaryButton(
                  label: 'Get Started',
                  isLoading: auth.isLoading,
                  onTap: _submit,
                ),
                const SizedBox(height: 28),
                _buildDivider(),
                const SizedBox(height: 20),
                _buildSocialButtons(),
                const SizedBox(height: 32),
                _buildFooter(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ── Logo ──────────────────────────────────────────────────────────────────

  Widget _buildLogo() {
    return Column(
      children: [
        Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            color: PQTheme.vvMist,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: PQTheme.vvPrimary, width: 1.5),
          ),
          child: const Icon(Icons.school_rounded,
              size: 36, color: PQTheme.vvPrimary),
        ),
        const SizedBox(height: 16),
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: 'pari',
                style: GoogleFonts.spaceGrotesk(
                  color: PQTheme.white88,
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.5,
                ),
              ),
              TextSpan(
                text: 'fiq',
                style: GoogleFonts.spaceGrotesk(
                  color: PQTheme.cyan,
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.5,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'The Twitch for Tutors',
          style: GoogleFonts.spaceGrotesk(
            color: PQTheme.vvMid,
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  // ── Role selector ─────────────────────────────────────────────────────────

  Widget _buildRoleSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Choose your role',
          style: GoogleFonts.spaceGrotesk(
            color: PQTheme.vvSoft,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _PQRoleCard(
                label: 'Student',
                subtitle: 'I want to learn',
                icon: Icons.school_outlined,
                accentColor: PQTheme.cyan,
                isSelected: _role == 'student',
                onTap: () => setState(() => _role = 'student'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _PQRoleCard(
                label: 'Tutor',
                subtitle: 'I want to teach',
                icon: Icons.cast_outlined,
                accentColor: PQTheme.vvPrimary,
                isSelected: _role == 'tutor',
                onTap: () => setState(() => _role = 'tutor'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ── Form fields ───────────────────────────────────────────────────────────

  Widget _buildFields() {
    return Column(
      children: [
        _PQTextField(
          label: 'Full Name',
          hint: 'Your name',
          controller: _nameCtrl,
          prefixIcon: Icons.person_outline_rounded,
        ),
        const SizedBox(height: 16),
        _PQTextField(
          label: 'Email Address',
          hint: 'email@example.com',
          controller: _emailCtrl,
          prefixIcon: Icons.mail_outline_rounded,
          keyboardType: TextInputType.emailAddress,
          validator: (v) {
            if (v == null || v.isEmpty) return 'Enter your email';
            if (!v.contains('@')) return 'Enter a valid email';
            return null;
          },
        ),
        const SizedBox(height: 16),
        _PQTextField(
          label: 'Password',
          hint: '••••••••',
          controller: _passCtrl,
          prefixIcon: Icons.lock_outline_rounded,
          isPassword: true,
          validator: (v) {
            if (v == null || v.length < 6) return 'Min 6 characters';
            return null;
          },
        ),
      ],
    );
  }

  // ── Divider ───────────────────────────────────────────────────────────────

  Widget _buildDivider() {
    return Row(
      children: [
        const Expanded(child: Divider(color: PQTheme.vvMist)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'OR CONTINUE WITH',
            style: GoogleFonts.spaceGrotesk(
              color: PQTheme.vvMid,
              fontSize: 10,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.0,
            ),
          ),
        ),
        const Expanded(child: Divider(color: PQTheme.vvMist)),
      ],
    );
  }

  // ── Social buttons ────────────────────────────────────────────────────────

  Widget _buildSocialButtons() {
    return Column(
      children: [
        _PQSocialButton(
          label: 'Continue with Google',
          icon: Icons.g_mobiledata_rounded,
          onTap: () => ref.read(authProvider.notifier).signInWithGoogle(),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _PQSocialButton(
                label: 'Outlook',
                icon: Icons.mail_outline_rounded,
                onTap: () {},
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _PQSocialButton(
                label: 'Apple',
                icon: Icons.apple_rounded,
                onTap: () {},
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ── Footer ────────────────────────────────────────────────────────────────

  Widget _buildFooter(BuildContext context) {
    return Column(
      children: [
        Text(
          'Join 50,000+ educators worldwide',
          style: GoogleFonts.spaceGrotesk(
            color: PQTheme.vvMid,
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 10),
        GestureDetector(
          onTap: () => context.push('/onboarding'),
          child: RichText(
            text: TextSpan(
              text: 'New here? ',
              style: GoogleFonts.spaceGrotesk(
                  color: PQTheme.vvMid, fontSize: 13),
              children: [
                TextSpan(
                  text: 'Create an account',
                  style: GoogleFonts.spaceGrotesk(
                    color: PQTheme.vvDeep,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    decoration: TextDecoration.underline,
                    decorationColor: PQTheme.vvDeep,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Private widgets — scoped to auth screens
// ─────────────────────────────────────────────────────────────────────────────

class _PQRoleCard extends StatelessWidget {
  final String label;
  final String subtitle;
  final IconData icon;
  final Color accentColor;
  final bool isSelected;
  final VoidCallback onTap;

  const _PQRoleCard({
    required this.label,
    required this.subtitle,
    required this.icon,
    required this.accentColor,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? PQTheme.vvDeep : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? PQTheme.vvPrimary : PQTheme.vvSoft,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Column(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: isSelected
                    ? accentColor.withValues(alpha: 0.15)
                    : PQTheme.vvInput,
                shape: BoxShape.circle,
              ),
              child: Icon(icon,
                  color: isSelected ? accentColor : PQTheme.vvMid,
                  size: 22),
            ),
            const SizedBox(height: 10),
            Text(
              label,
              style: GoogleFonts.spaceGrotesk(
                color: isSelected ? accentColor : PQTheme.vvSoft,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              subtitle,
              style: GoogleFonts.spaceGrotesk(
                color: PQTheme.vvMid,
                fontSize: 11,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _PQTextField extends StatefulWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final IconData prefixIcon;
  final bool isPassword;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;

  const _PQTextField({
    required this.label,
    required this.hint,
    required this.controller,
    required this.prefixIcon,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
    this.validator,
  });

  @override
  State<_PQTextField> createState() => _PQTextFieldState();
}

class _PQTextFieldState extends State<_PQTextField> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: GoogleFonts.spaceGrotesk(
            color: PQTheme.vvSoft,
            fontSize: 12,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.3,
          ),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: widget.controller,
          obscureText: widget.isPassword && _obscure,
          keyboardType: widget.keyboardType,
          validator: widget.validator,
          style: GoogleFonts.spaceGrotesk(
            color: Colors.white,
            fontSize: 14,
          ),
          decoration: InputDecoration(
            hintText: widget.hint,
            hintStyle: GoogleFonts.spaceGrotesk(
              color: PQTheme.vvMid,
              fontSize: 14,
            ),
            filled: true,
            fillColor: PQTheme.vvInput,
            prefixIcon:
                Icon(widget.prefixIcon, size: 18, color: PQTheme.vvMid),
            suffixIcon: widget.isPassword
                ? GestureDetector(
                    onTap: () => setState(() => _obscure = !_obscure),
                    child: Icon(
                      _obscure
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      size: 18,
                      color: PQTheme.vvMid,
                    ),
                  )
                : null,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: PQTheme.vvSoft),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: PQTheme.vvSoft),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide:
                  const BorderSide(color: PQTheme.vvPrimary, width: 1.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: PQTheme.red),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide:
                  const BorderSide(color: PQTheme.red, width: 1.5),
            ),
            errorStyle: GoogleFonts.spaceGrotesk(
              color: PQTheme.red,
              fontSize: 11,
            ),
            contentPadding: const EdgeInsets.symmetric(
                horizontal: 16, vertical: 14),
          ),
        ),
      ],
    );
  }
}

class _PQSocialButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _PQSocialButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 13),
        decoration: BoxDecoration(
          color: PQTheme.darkCard,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: PQTheme.vvSoft),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 20, color: PQTheme.vvSoft),
            const SizedBox(width: 8),
            Text(
              label,
              style: GoogleFonts.spaceGrotesk(
                color: PQTheme.vvSoft,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
