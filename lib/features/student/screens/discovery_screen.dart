import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/avatar_widget.dart';
import '../../../core/widgets/live_badge.dart';
import '../../../core/models/models.dart';
import '../providers/student_provider.dart';
import '../../../theme/parifiq_theme.dart';

const _categories = [
  ('Coding', Icons.code, Color(0xFFE0E7FF)),
  ('Math', Icons.functions, Color(0xFFFEF3C7)),
  ('Languages', Icons.language, Color(0xFFDCFCE7)),
  ('Design', Icons.brush, Color(0xFFFCE7F3)),
];

class DiscoveryScreen extends ConsumerWidget {
  const DiscoveryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final liveLessons = ref.watch(liveLessonsProvider);
    final topTutors = ref.watch(topTutorsProvider);

    return Scaffold(
      backgroundColor: PQTheme.lightBg,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _buildHeader(context)),
            SliverToBoxAdapter(child: _buildTrendingLessons(context, liveLessons)),
            SliverToBoxAdapter(child: _buildTopTutors(context, topTutors)),
            SliverToBoxAdapter(child: _buildCategories(context)),
            SliverToBoxAdapter(child: _buildBecomeTutorBanner(context)),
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
          // Logo
          Container(
            width: 32,
            height: 32,
            decoration: const BoxDecoration(
              color: AppColors.primaryText,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.school, color: Colors.white, size: 18),
          ),
          const SizedBox(width: 8),
          Text(
            'PARIFIQ',
            style: AppTextStyles.headlineSmall.copyWith(letterSpacing: 1),
          ),
          const Spacer(),
          GestureDetector(
            onTap: () => context.push('/student/browse/find-tutor'),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.surface,
                shape: BoxShape.circle,
                border: Border.all(color: PQTheme.lightBorder),
              ),
              child: const Icon(Icons.search, size: 20),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrendingLessons(BuildContext context, List<LessonModel> lessons) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Learn from the best, live.', style: AppTextStyles.displayMedium),
              const SizedBox(height: 4),
              Text(
                "80% of your subscription goes directly to tutors.",
                style: AppTextStyles.bodySmall,
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
          child: Row(
            children: [
              Text('Trending Lessons', style: AppTextStyles.headlineMedium),
              const Spacer(),
              Text(
                'View all',
                style: AppTextStyles.labelMedium.copyWith(
                  color: PQTheme.vvDeep,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 220,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: lessons.length,
            itemBuilder: (context, i) => _TrendingCard(
              lesson: lessons[i],
              onTap: () => context.push('/live-lesson/${lessons[i].id}'),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTopTutors(BuildContext context, List<TutorModel> tutors) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Top Rated Tutors', style: AppTextStyles.headlineMedium),
                    Text('Based on student success rates', style: AppTextStyles.bodySmall),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: PQTheme.lightBorder),
            ),
            child: Column(
              children: tutors.asMap().entries.map((entry) {
                final i = entry.key;
                final tutor = entry.value;
                return _TopTutorRow(
                  rank: i + 1,
                  tutor: tutor,
                  onBook: () => context.push('/tutor-profile/${tutor.id}'),
                  isLast: i == tutors.length - 1,
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategories(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Browse Categories', style: AppTextStyles.headlineMedium),
          const SizedBox(height: 16),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            childAspectRatio: 2.2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            children: _categories.map((cat) => _CategoryCard(
                  label: cat.$1,
                  icon: cat.$2,
                  bgColor: cat.$3,
                  onTap: () => context.push('/student/browse/find-tutor'),
                )).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildBecomeTutorBanner(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 0),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: PQTheme.navy,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Ready to teach?',
              style: AppTextStyles.headlineMedium.copyWith(color: Colors.white),
            ),
            const SizedBox(height: 8),
            Text(
              'Start your stream and keep 80% of your earnings from day one.',
              style: AppTextStyles.bodySmall.copyWith(color: Colors.white70),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                color: PQTheme.vvDeep,
                borderRadius: BorderRadius.circular(26),
              ),
              child: Center(
                child: Text(
                  'Become a Tutor',
                  style: AppTextStyles.labelLarge.copyWith(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TrendingCard extends StatelessWidget {
  final LessonModel lesson;
  final VoidCallback onTap;

  const _TrendingCard({required this.lesson, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 200,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: PQTheme.lightBorder),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(13),
          child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  height: 120,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(13)),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        AppColors.avatarColorFor(lesson.tutorName).withOpacity(0.8),
                        AppColors.primaryText,
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: 8,
                  left: 8,
                  child: LiveBadge(viewerCount: lesson.viewerCount, mini: true),
                ),
                Positioned(
                  bottom: 8,
                  left: 8,
                  right: 8,
                  child: Row(
                    children: [
                      ViewerCountBadge(count: lesson.viewerCount),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      AvatarWidget(name: lesson.tutorName, size: 22),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          lesson.tutorName,
                          style: AppTextStyles.caption,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    lesson.title,
                    style: AppTextStyles.titleMedium,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
        ),
      ),
    );
  }
}

class _TopTutorRow extends StatelessWidget {
  final int rank;
  final TutorModel tutor;
  final VoidCallback onBook;
  final bool isLast;

  const _TopTutorRow({
    required this.rank,
    required this.tutor,
    required this.onBook,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              SizedBox(
                width: 24,
                child: Text(
                  '0$rank',
                  style: AppTextStyles.labelMedium.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              const SizedBox(width: 8),
              AvatarWidget(name: tutor.name, size: 40),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(tutor.name, style: AppTextStyles.titleLarge),
                    Row(
                      children: [
                        const Icon(Icons.star, color: AppColors.warning, size: 12),
                        const SizedBox(width: 2),
                        Text(
                          '${tutor.rating} · ${tutor.followersFormatted} students',
                          style: AppTextStyles.caption,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: onBook,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                    border: Border.all(color: PQTheme.vvDeep),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text('Book', style: AppTextStyles.labelMedium.copyWith(fontWeight: FontWeight.w600, color: PQTheme.vvDeep)),
                ),
              ),
            ],
          ),
        ),
        if (!isLast) const Divider(height: 1, indent: 16, endIndent: 16),
      ],
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color bgColor;
  final VoidCallback onTap;

  const _CategoryCard({
    required this.label,
    required this.icon,
    required this.bgColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Icon(icon, size: 22, color: AppColors.primaryText),
            const SizedBox(width: 10),
            Text(label, style: AppTextStyles.titleLarge),
          ],
        ),
      ),
    );
  }
}
