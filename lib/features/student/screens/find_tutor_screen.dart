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

const _filterSubjects = ['Mathematics', 'Physics', 'Coding', 'Chemistry', 'Languages'];

class FindTutorScreen extends ConsumerStatefulWidget {
  const FindTutorScreen({super.key});

  @override
  ConsumerState<FindTutorScreen> createState() => _FindTutorScreenState();
}

class _FindTutorScreenState extends ConsumerState<FindTutorScreen> {
  final _searchCtrl = TextEditingController();

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(searchQueryProvider);
    final selectedSubjects = ref.watch(selectedSubjectsProvider);
    final tutors = ref.watch(filteredTutorsProvider);
    final liveTutors = tutors.where((t) => t.isLive).toList();

    return Scaffold(
      backgroundColor: PQTheme.lightBg,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => context.pop(),
                      child: const Icon(Icons.arrow_back_ios_new, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Find your Tutor', style: AppTextStyles.headlineLarge),
                          Text('Learn live from the best in the world', style: AppTextStyles.bodySmall),
                        ],
                      ),
                    ),
                    const Icon(Icons.tune, size: 22),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                child: TextField(
                  controller: _searchCtrl,
                  onChanged: (v) => ref.read(searchQueryProvider.notifier).state = v,
                  decoration: const InputDecoration(
                    hintText: 'Search subjects, names, or topics',
                    prefixIcon: Icon(Icons.search, size: 20),
                    filled: true,
                    fillColor: AppColors.surface,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(12)),
                      borderSide: BorderSide(color: PQTheme.vvSoft),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(12)),
                      borderSide: BorderSide(color: PQTheme.vvSoft),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(12)),
                      borderSide: BorderSide(color: PQTheme.vvDeep, width: 1.5),
                    ),
                    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 44,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  children: _filterSubjects.map((subj) {
                    final isSelected = selectedSubjects.contains(subj);
                    return GestureDetector(
                      onTap: () {
                        final set = Set<String>.from(selectedSubjects);
                        if (isSelected) {
                          set.remove(subj);
                        } else {
                          set.add(subj);
                        }
                        ref.read(selectedSubjectsProvider.notifier).state = set;
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        margin: const EdgeInsets.only(right: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: isSelected ? PQTheme.vvDeep : AppColors.surface,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: isSelected ? PQTheme.vvDeep : PQTheme.vvSoft,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.functions,
                              size: 14,
                              color: isSelected ? Colors.white : PQTheme.vvMid,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              subj,
                              style: AppTextStyles.labelMedium.copyWith(
                                color: isSelected ? Colors.white : AppColors.primaryText,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),

            // Streaming now
            if (liveTutors.isNotEmpty) ...[
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
                  child: Text('Streaming Now', style: AppTextStyles.headlineSmall),
                ),
              ),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 140,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: liveTutors.length,
                    itemBuilder: (context, i) => _StreamingNowCard(
                      tutor: liveTutors[i],
                      onTap: () => context.push('/live-lesson/${liveTutors[i].id}'),
                    ),
                  ),
                ),
              ),
            ],

            // Top rated tutors
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
                child: Text('Top Rated Tutors', style: AppTextStyles.headlineSmall),
              ),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, i) {
                  if (i >= tutors.length) return null;
                  return _TutorLeaderboardRow(
                    rank: i + 1,
                    tutor: tutors[i],
                    onBook: () => context.push('/tutor-profile/${tutors[i].id}'),
                  );
                },
                childCount: tutors.length,
              ),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Center(
                  child: GestureDetector(
                    onTap: () {},
                    child: Text(
                      'View Leaderboard',
                      style: AppTextStyles.titleMedium.copyWith(
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }
}

class _StreamingNowCard extends StatelessWidget {
  final TutorModel tutor;
  final VoidCallback onTap;

  const _StreamingNowCard({required this.tutor, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 160,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.avatarColorFor(tutor.name),
              AppColors.primaryText,
            ],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: 8,
              left: 8,
              child: LiveBadge(viewerCount: tutor.viewerCount, mini: true),
            ),
            Positioned(
              bottom: 8,
              left: 8,
              right: 8,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      AvatarWidget(name: tutor.name, size: 20, showBorder: true),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          tutor.name,
                          style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w600),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    tutor.subject,
                    style: const TextStyle(color: Colors.white70, fontSize: 10),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TutorLeaderboardRow extends StatelessWidget {
  final int rank;
  final TutorModel tutor;
  final VoidCallback onBook;

  const _TutorLeaderboardRow({
    required this.rank,
    required this.tutor,
    required this.onBook,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: PQTheme.lightBorder),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 20,
              child: Text(
                '$rank',
                style: AppTextStyles.labelMedium.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
            const SizedBox(width: 12),
            AvatarWidget(name: tutor.name, size: 44),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(tutor.name, style: AppTextStyles.titleLarge),
                  Row(
                    children: [
                      const Icon(Icons.star, color: AppColors.warning, size: 12),
                      const SizedBox(width: 3),
                      Text(
                        '${tutor.rating} · ${tutor.followersFormatted} students',
                        style: AppTextStyles.caption,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            if (tutor.isLive)
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: LiveBadge(mini: true),
              ),
            GestureDetector(
              onTap: onBook,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
    );
  }
}
