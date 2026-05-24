import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../providers/auth_provider.dart';
import '../../../theme/parifiq_theme.dart';

const _allSubjects = [
  'Mathematics',
  'Computer Science',
  'Physics',
  'Digital Art',
  'Economics',
  'Music Theory',
  'Chemistry',
  'Languages',
];

const _subjectIcons = {
  'Mathematics': Icons.functions,
  'Computer Science': Icons.code,
  'Physics': Icons.blur_on,
  'Digital Art': Icons.brush,
  'Economics': Icons.trending_up,
  'Music Theory': Icons.music_note,
  'Chemistry': Icons.science,
  'Languages': Icons.language,
};

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  String _selectedRole = 'student';
  final Set<String> _selectedSubjects = {'Mathematics', 'Computer Science', 'Digital Art'};

  Future<void> _createAccount() async {
    await ref.read(authProvider.notifier).register(
          name: 'New User',
          email: 'user@example.com',
          password: 'password123',
          role: _selectedRole,
          interests: _selectedSubjects.toList(),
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
    });

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top progress bar
              Container(
                height: 4,
                decoration: BoxDecoration(
                  color: PQTheme.lightBorder,
                  borderRadius: BorderRadius.circular(2),
                ),
                child: FractionallySizedBox(
                  widthFactor: 0.66,
                  child: Container(
                    decoration: BoxDecoration(
                      color: PQTheme.vvMid,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),

              Text('Welcome to Parifiq', style: AppTextStyles.displayMedium),
              const SizedBox(height: 8),
              Text(
                'Choose how you want to experience the future of live education.',
                style: AppTextStyles.bodyMedium.copyWith(color: PQTheme.vvMid),
              ),
              const SizedBox(height: 28),

              // Role section header
              Text(
                'I WANT TO JOIN AS A...',
                style: AppTextStyles.overline,
              ),
              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(child: _OnboardingRoleCard(
                    label: 'Student',
                    subtitle: 'Discover streams & learn live',
                    icon: Icons.school,
                    isSelected: _selectedRole == 'student',
                    onTap: () => setState(() => _selectedRole = 'student'),
                  )),
                  const SizedBox(width: 12),
                  Expanded(child: _OnboardingRoleCard(
                    label: 'Tutor',
                    subtitle: 'Stream lessons & earn 80%',
                    icon: Icons.help_outline,
                    isSelected: _selectedRole == 'tutor',
                    onTap: () => setState(() => _selectedRole = 'tutor'),
                  )),
                ],
              ),
              const SizedBox(height: 32),

              // Interests
              Row(
                children: [
                  Expanded(
                    child: Text('Pick your interests', style: AppTextStyles.headlineMedium),
                  ),
                  Container(
                    width: 24,
                    height: 24,
                    decoration: const BoxDecoration(
                      color: AppColors.warning,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        '${_selectedSubjects.length}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                'Personalize your discovery feed',
                style: AppTextStyles.bodySmall,
              ),
              const SizedBox(height: 16),

              ..._allSubjects.map((subject) => _InterestTile(
                    label: subject,
                    icon: _subjectIcons[subject] ?? Icons.star,
                    isSelected: _selectedSubjects.contains(subject),
                    onTap: () {
                      setState(() {
                        if (_selectedSubjects.contains(subject)) {
                          _selectedSubjects.remove(subject);
                        } else {
                          _selectedSubjects.add(subject);
                        }
                      });
                    },
                  )),
              const SizedBox(height: 24),

              // Tutor verification info
              if (_selectedRole == 'tutor')
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: PQTheme.vvPale,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: PQTheme.vvSoft),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.verified_outlined, color: AppColors.accent, size: 20),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Tutors undergo a quick verification process to ensure lesson quality.',
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.accent,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

              const SizedBox(height: 28),

              AppButton(
                label: 'Next',
                onTap: () => context.go('/create-account', extra: {
                  'role': _selectedRole,
                  'interests': _selectedSubjects.toList(),
                }),
                backgroundColor: PQTheme.vvDeep,
              ),
              const SizedBox(height: 16),
              Center(
                child: GestureDetector(
                  onTap: () => context.go('/login'),
                  child: Text(
                    'Log in to existing account',
                    style: AppTextStyles.bodyMedium.copyWith(
                      decoration: TextDecoration.underline,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _OnboardingRoleCard extends StatelessWidget {
  final String label;
  final String subtitle;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _OnboardingRoleCard({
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
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? PQTheme.vvDeep : AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? PQTheme.vvDeep : PQTheme.lightBorder,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: isSelected ? Colors.white24 : PQTheme.lightBg,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: isSelected ? Colors.white : PQTheme.vvMid,
                size: 20,
              ),
            ),
            const SizedBox(height: 10),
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
                color: isSelected ? Colors.white70 : PQTheme.vvMid,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InterestTile extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _InterestTile({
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
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isSelected ? PQTheme.vvDeep : AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? PQTheme.vvDeep : PQTheme.lightBorder,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 18,
              color: isSelected ? Colors.white : PQTheme.vvMid,
            ),
            const SizedBox(width: 12),
            Text(
              label,
              style: AppTextStyles.titleMedium.copyWith(
                color: isSelected ? Colors.white : AppColors.primaryText,
              ),
            ),
            const Spacer(),
            if (isSelected)
              const Icon(Icons.check_circle, size: 18, color: Colors.white),
          ],
        ),
      ),
    );
  }
}
