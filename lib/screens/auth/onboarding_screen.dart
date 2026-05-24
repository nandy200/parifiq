import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/parifiq_theme.dart';
import '../../widgets/pq_widgets.dart';
import '../../features/auth/providers/auth_provider.dart';

// ── Interest data ─────────────────────────────────────────────────────────────

const _interests = [
  (label: 'Mathematics',       icon: Icons.functions_rounded),
  (label: 'Computer Science',  icon: Icons.code_rounded),
  (label: 'Physics',           icon: Icons.science_outlined),
  (label: 'Digital Art',       icon: Icons.brush_outlined),
  (label: 'Economics',         icon: Icons.bar_chart_rounded),
  (label: 'Music Theory',      icon: Icons.music_note_outlined),
  (label: 'Chemistry',         icon: Icons.biotech_outlined),
  (label: 'Languages',         icon: Icons.language_rounded),
];

// ─────────────────────────────────────────────────────────────────────────────
// OnboardingScreen
// ─────────────────────────────────────────────────────────────────────────────

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  String _role = 'student';
  final Set<String> _selected = {};

  final _formKey  = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl= TextEditingController();
  final _passCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    await ref.read(authProvider.notifier).register(
          name: _nameCtrl.text.trim(),
          email: _emailCtrl.text.trim(),
          password: _passCtrl.text,
          role: _role,
          interests: _selected.toList(),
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
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildProgressBar(),
                const SizedBox(height: 28),
                _buildHeading(),
                const SizedBox(height: 24),
                _buildRoleSelector(),
                const SizedBox(height: 28),
                _buildFormFields(),
                const SizedBox(height: 28),
                _buildInterests(),
                const SizedBox(height: 24),
                _buildVerificationNotice(),
                const SizedBox(height: 28),
                PQPrimaryButton(
                  label: 'Create Account',
                  isLoading: auth.isLoading,
                  onTap: _submit,
                ),
                const SizedBox(height: 20),
                Center(
                  child: GestureDetector(
                    onTap: () => context.go('/login'),
                    child: Text(
                      'Log in to existing account',
                      style: GoogleFonts.spaceGrotesk(
                        color: PQTheme.vvDeep,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        decoration: TextDecoration.underline,
                        decorationColor: PQTheme.vvDeep,
                      ),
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

  // ── Progress bar ────────────────────────────────────────────────────────────

  Widget _buildProgressBar() {
    return Row(
      children: List.generate(3, (i) {
        final isActive = i == 0;
        return Expanded(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: 4,
            margin: EdgeInsets.only(right: i < 2 ? 6 : 0),
            decoration: BoxDecoration(
              color: isActive ? PQTheme.vvMid : PQTheme.vvSoft,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        );
      }),
    );
  }

  // ── Heading ─────────────────────────────────────────────────────────────────

  Widget _buildHeading() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Welcome to',
          style: GoogleFonts.spaceGrotesk(
            color: PQTheme.vvMid,
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(height: 4),
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: 'Pari',
                style: GoogleFonts.spaceGrotesk(
                  color: PQTheme.vvSoft,
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.3,
                ),
              ),
              TextSpan(
                text: 'fiq',
                style: GoogleFonts.spaceGrotesk(
                  color: PQTheme.cyan,
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.3,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ── Role selector ───────────────────────────────────────────────────────────

  Widget _buildRoleSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'I am a...',
          style: GoogleFonts.spaceGrotesk(
            color: PQTheme.vvSoft,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _RoleCard(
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
              child: _RoleCard(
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

  // ── Form fields ─────────────────────────────────────────────────────────────

  Widget _buildFormFields() {
    return Column(
      children: [
        _OnboardingField(
          label: 'Full Name',
          hint: 'Your name',
          controller: _nameCtrl,
          icon: Icons.person_outline_rounded,
          validator: (v) =>
              (v == null || v.isEmpty) ? 'Enter your name' : null,
        ),
        const SizedBox(height: 14),
        _OnboardingField(
          label: 'Email',
          hint: 'email@example.com',
          controller: _emailCtrl,
          icon: Icons.mail_outline_rounded,
          keyboardType: TextInputType.emailAddress,
          validator: (v) {
            if (v == null || v.isEmpty) return 'Enter your email';
            if (!v.contains('@')) return 'Invalid email';
            return null;
          },
        ),
        const SizedBox(height: 14),
        _OnboardingField(
          label: 'Password',
          hint: '6+ characters',
          controller: _passCtrl,
          icon: Icons.lock_outline_rounded,
          isPassword: true,
          validator: (v) =>
              (v == null || v.length < 6) ? 'Min 6 characters' : null,
        ),
      ],
    );
  }

  // ── Interests ───────────────────────────────────────────────────────────────

  Widget _buildInterests() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Pick your interests',
          style: GoogleFonts.spaceGrotesk(
            color: PQTheme.vvSoft,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Choose at least one to personalise your feed.',
          style: GoogleFonts.spaceGrotesk(
            color: PQTheme.vvMid,
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 14),
        Column(
          children: _interests.map((item) {
            final isSelected = _selected.contains(item.label);
            return _InterestRow(
              label: item.label,
              icon: item.icon,
              isSelected: isSelected,
              onTap: () => setState(() {
                if (isSelected) {
                  _selected.remove(item.label);
                } else {
                  _selected.add(item.label);
                }
              }),
            );
          }).toList(),
        ),
      ],
    );
  }

  // ── Verification notice ──────────────────────────────────────────────────────

  Widget _buildVerificationNotice() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: PQTheme.vvPale,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: PQTheme.vvSoft),
      ),
      child: Row(
        children: [
          const Icon(Icons.verified_outlined, color: PQTheme.vvPrimary, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Email verification',
                  style: GoogleFonts.spaceGrotesk(
                    color: PQTheme.cyan,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  "We'll send a verification link after you create your account.",
                  style: GoogleFonts.spaceGrotesk(
                    color: PQTheme.cyan,
                    fontSize: 11,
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

// ─────────────────────────────────────────────────────────────────────────────
// Private sub-widgets
// ─────────────────────────────────────────────────────────────────────────────

class _RoleCard extends StatelessWidget {
  final String label;
  final String subtitle;
  final IconData icon;
  final Color accentColor;
  final bool isSelected;
  final VoidCallback onTap;

  const _RoleCard({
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
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        decoration: BoxDecoration(
          color: isSelected ? PQTheme.vvDeep : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? PQTheme.vvPrimary : PQTheme.vvSoft,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: isSelected
                    ? accentColor.withValues(alpha: 0.15)
                    : PQTheme.vvInput,
                shape: BoxShape.circle,
              ),
              child: Icon(icon,
                  color: isSelected ? accentColor : PQTheme.vvMid,
                  size: 18),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: GoogleFonts.spaceGrotesk(
                      color: isSelected ? accentColor : PQTheme.vvSoft,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: GoogleFonts.spaceGrotesk(
                      color: PQTheme.vvMid,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Icon(Icons.check_circle_rounded,
                  color: accentColor, size: 16),
          ],
        ),
      ),
    );
  }
}

class _InterestRow extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _InterestRow({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? PQTheme.vvDeep : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? PQTheme.vvPrimary : PQTheme.vvSoft,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 18,
              color: isSelected ? PQTheme.cyan : PQTheme.vvMid,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: GoogleFonts.spaceGrotesk(
                  color: isSelected ? Colors.white : PQTheme.vvMid,
                  fontSize: 14,
                  fontWeight:
                      isSelected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 180),
              child: isSelected
                  ? const Icon(Icons.check_circle_rounded,
                      key: ValueKey(true),
                      size: 18,
                      color: PQTheme.cyan)
                  : const Icon(Icons.radio_button_unchecked_rounded,
                      key: ValueKey(false),
                      size: 18,
                      color: PQTheme.vvMist),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingField extends StatefulWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final IconData icon;
  final bool isPassword;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;

  const _OnboardingField({
    required this.label,
    required this.hint,
    required this.controller,
    required this.icon,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
    this.validator,
  });

  @override
  State<_OnboardingField> createState() => _OnboardingFieldState();
}

class _OnboardingFieldState extends State<_OnboardingField> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: widget.isPassword && _obscure,
      keyboardType: widget.keyboardType,
      validator: widget.validator,
      style: GoogleFonts.spaceGrotesk(color: Colors.white, fontSize: 14),
      decoration: InputDecoration(
        labelText: widget.label,
        labelStyle:
            GoogleFonts.spaceGrotesk(color: PQTheme.vvMid, fontSize: 12),
        hintText: widget.hint,
        hintStyle:
            GoogleFonts.spaceGrotesk(color: PQTheme.vvMid, fontSize: 14),
        filled: true,
        fillColor: PQTheme.vvInput,
        prefixIcon: Icon(widget.icon, size: 18, color: PQTheme.vvMid),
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
          borderSide: const BorderSide(color: PQTheme.red, width: 1.5),
        ),
        errorStyle: GoogleFonts.spaceGrotesk(color: PQTheme.red, fontSize: 11),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
    );
  }
}
