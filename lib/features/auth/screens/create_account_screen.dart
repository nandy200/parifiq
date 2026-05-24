import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/slideshow_background.dart';
import '../../../theme/parifiq_theme.dart';
import '../providers/auth_provider.dart';

class CreateAccountScreen extends ConsumerStatefulWidget {
  final String initialRole;
  final List<String> initialInterests;

  const CreateAccountScreen({
    super.key,
    this.initialRole = 'student',
    this.initialInterests = const [],
  });

  @override
  ConsumerState<CreateAccountScreen> createState() =>
      _CreateAccountScreenState();
}

class _CreateAccountScreenState extends ConsumerState<CreateAccountScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _showPassword = false;

  late String _role;
  late Set<String> _interests;
  String _weeklyGoal = '5 hours / week — regular';

  // Tutor-only
  final _displayNameCtrl = TextEditingController();
  String _primarySubject = 'Mathematics';
  String _experience = '1–3 years';
  final _rateCtrl = TextEditingController();
  final _bioCtrl = TextEditingController();

  static const _subjects = [
    'Mathematics', 'Physics', 'Computer Science', 'Chemistry',
    'Languages', 'Economics', 'Digital Art', 'Music Theory',
  ];
  static const _subjectLabels = {
    'Mathematics': 'Maths', 'Physics': 'Physics',
    'Computer Science': 'Coding', 'Chemistry': 'Chemistry',
    'Languages': 'Languages', 'Economics': 'Economics',
    'Digital Art': 'Digital art', 'Music Theory': 'Music',
  };
  static const _goals = [
    '2 hours / week — casual', '5 hours / week — regular',
    '10 hours / week — intensive', '15+ hours / week — full-time',
  ];
  static const _experienceLevels = [
    'Under 1 year', '1–3 years', '3–5 years', '5–10 years', '10+ years',
  ];

  @override
  void initState() {
    super.initState();
    _role = widget.initialRole;
    _interests = widget.initialInterests.isNotEmpty
        ? Set.from(widget.initialInterests)
        : {'Mathematics'};
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _displayNameCtrl.dispose();
    _rateCtrl.dispose();
    _bioCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    await ref.read(authProvider.notifier).register(
          name: _nameCtrl.text.trim(),
          email: _emailCtrl.text.trim(),
          password: _passwordCtrl.text,
          role: _role,
          interests: _interests.toList(),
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
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // ── Header ────────────────────────────────────────
                          Padding(
                            padding:
                                const EdgeInsets.fromLTRB(24, 28, 24, 0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      width: 32,
                                      height: 32,
                                      decoration: BoxDecoration(
                                        color: PQTheme.vvDeep,
                                        borderRadius:
                                            BorderRadius.circular(8),
                                      ),
                                      child: const Icon(Icons.school,
                                          color: Colors.white, size: 17),
                                    ),
                                    const SizedBox(width: 10),
                                    Text('Parifiq',
                                        style: AppTextStyles.headlineMedium),
                                  ],
                                ),
                                const SizedBox(height: 20),
                                Text('Create your account',
                                    style: AppTextStyles.headlineLarge
                                        .copyWith(fontWeight: FontWeight.w500)),
                                const SizedBox(height: 4),
                                Text(
                                  'Join 50,000+ educators and learners worldwide',
                                  style: AppTextStyles.bodySmall,
                                ),
                                const SizedBox(height: 20),

                                // Role toggle
                                Row(
                                  children: [
                                    Expanded(
                                      child: _RoleButton(
                                        label: 'Student',
                                        subtitle: 'I want to learn',
                                        icon: Icons.laptop_outlined,
                                        isSelected: _role == 'student',
                                        onTap: () => setState(
                                            () => _role = 'student'),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: _RoleButton(
                                        label: 'Tutor',
                                        subtitle: 'Stream & earn 80%',
                                        icon: Icons.videocam_outlined,
                                        isSelected: _role == 'tutor',
                                        onTap: () =>
                                            setState(() => _role = 'tutor'),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          // ── Shared fields ─────────────────────────────────
                          Padding(
                            padding:
                                const EdgeInsets.fromLTRB(24, 24, 24, 0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _InlineField(
                                  label: 'Full name',
                                  hint: 'Enter your full name',
                                  icon: Icons.person_outline,
                                  controller: _nameCtrl,
                                  validator: (v) =>
                                      (v == null || v.trim().isEmpty)
                                          ? 'Enter your name'
                                          : null,
                                ),
                                const SizedBox(height: 14),
                                _InlineField(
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
                                _PasswordInlineField(
                                  controller: _passwordCtrl,
                                  show: _showPassword,
                                  onToggle: () => setState(
                                      () => _showPassword = !_showPassword),
                                  validator: (v) =>
                                      (v == null || v.length < 6)
                                          ? 'Min. 6 characters'
                                          : null,
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 20),
                          const Divider(height: 1, thickness: 0.5,
                              color: Color(0xFFE5E7EB)),
                          const SizedBox(height: 16),

                          // ── Role-specific fields ──────────────────────────
                          if (_role == 'student')
                            _StudentSection(
                              subjects: _subjects,
                              subjectLabels: _subjectLabels,
                              goals: _goals,
                              interests: _interests,
                              weeklyGoal: _weeklyGoal,
                              onToggle: (s) => setState(() {
                                if (_interests.contains(s)) {
                                  if (_interests.length > 1) {
                                    _interests.remove(s);
                                  }
                                } else {
                                  _interests.add(s);
                                }
                              }),
                              onGoalChanged: (v) =>
                                  setState(() => _weeklyGoal = v),
                            )
                          else
                            _TutorSection(
                              displayNameCtrl: _displayNameCtrl,
                              primarySubject: _primarySubject,
                              subjects: _subjects,
                              experience: _experience,
                              experienceLevels: _experienceLevels,
                              rateCtrl: _rateCtrl,
                              bioCtrl: _bioCtrl,
                              onSubjectChanged: (v) =>
                                  setState(() => _primarySubject = v),
                              onExperienceChanged: (v) =>
                                  setState(() => _experience = v),
                            ),

                          // ── CTA + social ──────────────────────────────────
                          Padding(
                            padding:
                                const EdgeInsets.fromLTRB(24, 0, 24, 28),
                            child: Column(
                              children: [
                                AppButton(
                                  label: _role == 'student'
                                      ? 'Create student account'
                                      : 'Create tutor account',
                                  isLoading: auth.isLoading,
                                  onTap: _submit,
                                  backgroundColor: PQTheme.vvDeep,
                                  foregroundColor: Colors.white,
                                  borderRadius: 10,
                                  height: 46,
                                ),
                                const SizedBox(height: 16),
                                Row(children: [
                                  const Expanded(
                                      child: Divider(
                                          thickness: 0.5,
                                          color: Color(0xFFE5E7EB))),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12),
                                    child: Text('or continue with',
                                        style: AppTextStyles.caption),
                                  ),
                                  const Expanded(
                                      child: Divider(
                                          thickness: 0.5,
                                          color: Color(0xFFE5E7EB))),
                                ]),
                                const SizedBox(height: 16),
                                Row(
                                  children: [
                                    Expanded(
                                      child: _SocialButton(
                                        label: 'Google',
                                        icon: Icons.g_mobiledata,
                                        onTap: () => ref
                                            .read(authProvider.notifier)
                                            .signInWithGoogle(),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: _SocialButton(
                                          label: 'Apple',
                                          icon: Icons.apple,
                                          onTap: () {}),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: _SocialButton(
                                          label: 'Outlook',
                                          icon: Icons.mail_outline,
                                          onTap: () {}),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 20),
                                GestureDetector(
                                  onTap: () => context.go('/login'),
                                  child: RichText(
                                    text: TextSpan(
                                      text: 'Already have an account? ',
                                      style: AppTextStyles.bodySmall,
                                      children: [
                                        TextSpan(
                                          text: 'Log in',
                                          style:
                                              AppTextStyles.bodySmall.copyWith(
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

// ── Role toggle button ──────────────────────────────────────────────────────

class _RoleButton extends StatelessWidget {
  final String label;
  final String subtitle;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _RoleButton({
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
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
        decoration: BoxDecoration(
          color: isSelected ? PQTheme.vvDeep : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? PQTheme.vvPrimary : PQTheme.vvSoft,
            width: isSelected ? 2 : 0.5,
          ),
        ),
        child: Column(
          children: [
            Icon(icon,
                size: 22,
                color:
                    isSelected ? PQTheme.vvDeep : PQTheme.vvMid),
            const SizedBox(height: 6),
            Text(
              label,
              style: AppTextStyles.labelMedium.copyWith(
                color: isSelected
                    ? const Color(0xFF3C3489)
                    : AppColors.primaryText,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: AppTextStyles.caption.copyWith(
                color: isSelected ? PQTheme.vvDeep : PQTheme.vvMid,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Inline text field ───────────────────────────────────────────────────────

class _InlineField extends StatelessWidget {
  final String label;
  final String hint;
  final IconData icon;
  final TextEditingController? controller;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;

  const _InlineField({
    required this.label,
    required this.hint,
    required this.icon,
    this.controller,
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
            border: Border.all(color: PQTheme.vvSoft),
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

// ── Password field with show/hide ───────────────────────────────────────────

class _PasswordInlineField extends StatelessWidget {
  final TextEditingController controller;
  final bool show;
  final VoidCallback onToggle;
  final String? Function(String?)? validator;

  const _PasswordInlineField({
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
            border: Border.all(color: PQTheme.vvSoft),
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
                    hintText: 'Min. 6 characters',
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

// ── Student-specific section ────────────────────────────────────────────────

class _StudentSection extends StatelessWidget {
  final List<String> subjects;
  final Map<String, String> subjectLabels;
  final List<String> goals;
  final Set<String> interests;
  final String weeklyGoal;
  final void Function(String) onToggle;
  final void Function(String) onGoalChanged;

  const _StudentSection({
    required this.subjects,
    required this.subjectLabels,
    required this.goals,
    required this.interests,
    required this.weeklyGoal,
    required this.onToggle,
    required this.onGoalChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('YOUR LEARNING INTERESTS', style: AppTextStyles.overline),
          const SizedBox(height: 12),
          Text(
            'Pick your subjects',
            style: AppTextStyles.labelMedium
                .copyWith(fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: subjects.map((s) {
              final sel = interests.contains(s);
              return GestureDetector(
                onTap: () => onToggle(s),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 11, vertical: 5),
                  decoration: BoxDecoration(
                    color: sel ? PQTheme.vvDeep : Colors.white,
                    borderRadius: BorderRadius.circular(99),
                    border: Border.all(
                      color: sel ? PQTheme.vvPrimary : PQTheme.vvSoft,
                    ),
                  ),
                  child: Text(
                    subjectLabels[s] ?? s,
                    style: AppTextStyles.caption.copyWith(
                      color: sel ? Colors.white : PQTheme.vvMid,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 14),
          Text('Weekly learning goal',
              style: AppTextStyles.labelMedium
                  .copyWith(fontWeight: FontWeight.w500)),
          const SizedBox(height: 5),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: PQTheme.vvSoft),
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: weeklyGoal,
                isExpanded: true,
                style: AppTextStyles.bodySmall
                    .copyWith(color: AppColors.primaryText),
                items: goals
                    .map((g) =>
                        DropdownMenuItem(value: g, child: Text(g)))
                    .toList(),
                onChanged: (v) {
                  if (v != null) onGoalChanged(v);
                },
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

// ── Tutor-specific section ──────────────────────────────────────────────────

class _TutorSection extends StatelessWidget {
  final TextEditingController displayNameCtrl;
  final String primarySubject;
  final List<String> subjects;
  final String experience;
  final List<String> experienceLevels;
  final TextEditingController rateCtrl;
  final TextEditingController bioCtrl;
  final void Function(String) onSubjectChanged;
  final void Function(String) onExperienceChanged;

  const _TutorSection({
    required this.displayNameCtrl,
    required this.primarySubject,
    required this.subjects,
    required this.experience,
    required this.experienceLevels,
    required this.rateCtrl,
    required this.bioCtrl,
    required this.onSubjectChanged,
    required this.onExperienceChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('YOUR TEACHING PROFILE', style: AppTextStyles.overline),
          const SizedBox(height: 12),
          _InlineField(
            label: 'Display name',
            hint: 'e.g. Prof. Sarah Jenkins',
            icon: Icons.alternate_email,
            controller: displayNameCtrl,
          ),
          const SizedBox(height: 14),
          Text('Primary subject',
              style: AppTextStyles.labelMedium
                  .copyWith(fontWeight: FontWeight.w500)),
          const SizedBox(height: 5),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: PQTheme.vvSoft),
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: primarySubject,
                isExpanded: true,
                style: AppTextStyles.bodySmall
                    .copyWith(color: AppColors.primaryText),
                items: subjects
                    .map((s) =>
                        DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (v) {
                  if (v != null) onSubjectChanged(v);
                },
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text('Teaching experience',
              style: AppTextStyles.labelMedium
                  .copyWith(fontWeight: FontWeight.w500)),
          const SizedBox(height: 5),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: PQTheme.vvSoft),
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: experience,
                isExpanded: true,
                style: AppTextStyles.bodySmall
                    .copyWith(color: AppColors.primaryText),
                items: experienceLevels
                    .map((e) =>
                        DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (v) {
                  if (v != null) onExperienceChanged(v);
                },
              ),
            ),
          ),
          const SizedBox(height: 14),
          _InlineField(
            label: '1-on-1 hourly rate (USD)',
            hint: 'e.g. 60',
            icon: Icons.attach_money,
            controller: rateCtrl,
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 14),
          Text('Short bio',
              style: AppTextStyles.labelMedium
                  .copyWith(fontWeight: FontWeight.w500)),
          const SizedBox(height: 5),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: PQTheme.vvSoft),
              borderRadius: BorderRadius.circular(10),
            ),
            child: TextField(
              controller: bioCtrl,
              maxLines: 3,
              style: AppTextStyles.bodySmall
                  .copyWith(color: AppColors.primaryText),
              decoration: InputDecoration(
                hintText:
                    'Tell students about your background and teaching style…',
                hintStyle: AppTextStyles.bodySmall,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.all(12),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: PQTheme.vvPale,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: PQTheme.vvSoft),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.verified_outlined,
                    size: 16, color: PQTheme.vvPrimary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Tutors go through a quick verification. You can set up your channel now and go live once approved.',
                    style: AppTextStyles.caption
                        .copyWith(color: AppColors.accent),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

// ── Social auth button ──────────────────────────────────────────────────────

class _SocialButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _SocialButton({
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
          border: Border.all(color: PQTheme.vvSoft),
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
