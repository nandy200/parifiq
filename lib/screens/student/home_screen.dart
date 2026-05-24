import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/parifiq_theme.dart';
import '../../widgets/pq_widgets.dart';
import '../../core/models/models.dart';
import '../../features/auth/providers/auth_provider.dart';

// ── Category chips data ───────────────────────────────────────────────────────

const _categories = [
  (label: 'All',       icon: Icons.apps_rounded),
  (label: 'Live',      icon: Icons.circle),
  (label: 'STEM',      icon: Icons.science_outlined),
  (label: 'Business',  icon: Icons.trending_up_rounded),
  (label: 'Languages', icon: Icons.language_rounded),
  (label: 'Music',     icon: Icons.music_note_rounded),
];

// ── Trending tags data ────────────────────────────────────────────────────────

const _trendingTags = [
  (label: '#calculus',   tint: _TagTint.violet),
  (label: '#livemath',   tint: _TagTint.cyan),
  (label: '#python',     tint: _TagTint.violet),
  (label: '#investing',  tint: _TagTint.amber),
  (label: '#music',      tint: _TagTint.cyan),
  (label: '#physics',    tint: _TagTint.violet),
  (label: '#webdev',     tint: _TagTint.amber),
  (label: '#español',    tint: _TagTint.cyan),
];

enum _TagTint { violet, cyan, amber }

// ─────────────────────────────────────────────────────────────────────────────
// HomeScreen
// ─────────────────────────────────────────────────────────────────────────────

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int _categoryIndex = 0;
  final _searchCtrl = TextEditingController();

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  // ── Mock data (replace with Riverpod providers when API is ready) ──────────

  List<TutorModel> get _liveTutors => MockData.tutors.where((t) => t.isLive).toList();
  List<LessonModel> get _liveLessons => MockData.liveLessons;

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authProvider).user;

    return Scaffold(
      backgroundColor: PQTheme.lightBg,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _buildTopBar(user)),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: PQSearchBar(
                  controller: _searchCtrl,
                  placeholder: 'Search tutors, subjects, topics...',
                  showFilterIcon: true,
                  onFilterTap: () {},
                ),
              ),
            ),
            SliverToBoxAdapter(child: _buildCategoryChips()),
            SliverToBoxAdapter(child: _buildFeaturedCard()),
            SliverToBoxAdapter(
              child: PQSectionHeader(
                title: 'Live Now',
                actionLabel: 'See all',
                onAction: () => context.go('/browse'),
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 14),
              ),
            ),
            SliverToBoxAdapter(child: _buildLiveNowRow()),
            SliverToBoxAdapter(
              child: PQSectionHeader(
                title: 'Top Tutors',
                actionLabel: 'See all',
                onAction: () => context.go('/browse'),
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 14),
              ),
            ),
            SliverToBoxAdapter(child: _buildTopTutorsRow()),
            SliverToBoxAdapter(
              child: PQSectionHeader(
                title: 'Trending',
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 14),
              ),
            ),
            SliverToBoxAdapter(child: _buildTrendingTags()),
            const SliverToBoxAdapter(child: SizedBox(height: 32)),
          ],
        ),
      ),
    );
  }

  // ── Top bar ─────────────────────────────────────────────────────────────────

  Widget _buildTopBar(UserModel? user) {
    final initials = user?.initials ?? 'AJ';
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Row(
        children: [
          // Logo
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: 'pari',
                  style: GoogleFonts.spaceGrotesk(
                    color: PQTheme.vvSoft,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.3,
                  ),
                ),
                TextSpan(
                  text: 'fiq',
                  style: GoogleFonts.spaceGrotesk(
                    color: PQTheme.cyan,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.3,
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          // Search icon pill
          GestureDetector(
            onTap: () => context.push('/find-tutor'),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: PQTheme.vvPale,
                shape: BoxShape.circle,
                border: Border.all(color: PQTheme.vvSoft),
              ),
              child: const Icon(Icons.search_rounded,
                  size: 20, color: PQTheme.vvMid),
            ),
          ),
          const SizedBox(width: 10),
          // Avatar
          PQAvatarInitials(
            initials: initials,
            backgroundColor: PQTheme.vvPrimary,
            size: 40,
          ),
        ],
      ),
    );
  }

  // ── Category chips ───────────────────────────────────────────────────────────

  Widget _buildCategoryChips() {
    return SizedBox(
      height: 46,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
        itemCount: _categories.length,
        itemBuilder: (context, i) {
          final cat = _categories[i];
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: PQChip(
              label: cat.label,
              icon: cat.icon,
              isSelected: _categoryIndex == i,
              onTap: () => setState(() => _categoryIndex = i),
            ),
          );
        },
      ),
    );
  }

  // ── Featured live card ───────────────────────────────────────────────────────

  Widget _buildFeaturedCard() {
    final lesson = _liveLessons.isNotEmpty ? _liveLessons.first : null;
    if (lesson == null) return const SizedBox.shrink();

    final tutor = MockData.tutors.firstWhere(
      (t) => t.id == lesson.tutorId,
      orElse: () => MockData.tutors.first,
    );

    return GestureDetector(
      onTap: () => context.push('/live-stream/${lesson.id}'),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
        child: Container(
          height: 200,
          decoration: BoxDecoration(
            color: PQTheme.darkSurface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: PQTheme.vvMist),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(19),
            child: Stack(
              children: [
                // Ambient glow — top-right
                Positioned(
                  top: -40,
                  right: -40,
                  child: Container(
                    width: 160,
                    height: 160,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          PQTheme.vvGlow,
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
                // Ambient glow — bottom-left
                Positioned(
                  bottom: -40,
                  left: -40,
                  child: Container(
                    width: 140,
                    height: 140,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          PQTheme.cyanMist,
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),

                // Content
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // LIVE badge + viewer count
                      Row(
                        children: [
                          const PQLiveBadge(),
                          const SizedBox(width: 8),
                          PQViewerCount(count: lesson.viewerCount),
                        ],
                      ),
                      const Spacer(),
                      // Session title
                      Text(
                        lesson.title,
                        style: GoogleFonts.spaceGrotesk(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          height: 1.3,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 12),
                      // Tutor row
                      Row(
                        children: [
                          PQAvatarInitials(
                            initials: tutor.initials,
                            backgroundColor:
                                AppColors.avatarColorFor(tutor.name),
                            size: 28,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              tutor.name,
                              style: GoogleFonts.spaceGrotesk(
                                color: PQTheme.white60,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          PQJoinButton(
                            onTap: () =>
                                context.push('/live-stream/${lesson.id}'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ── Live Now horizontal row ──────────────────────────────────────────────────

  Widget _buildLiveNowRow() {
    return SizedBox(
      height: 230,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: _liveLessons.length,
        itemBuilder: (context, i) {
          final lesson = _liveLessons[i];
          return PQLiveSessionCard(
            title: lesson.title,
            tutorName: lesson.tutorName,
            viewerCount: lesson.viewerCount,
            thumbnailColor: AppColors.avatarColorFor(lesson.tutorName),
            onTap: () => context.push('/live-stream/${lesson.id}'),
          );
        },
      ),
    );
  }

  // ── Top Tutors horizontal row ────────────────────────────────────────────────

  Widget _buildTopTutorsRow() {
    return SizedBox(
      height: 210,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: _liveTutors.length,
        itemBuilder: (context, i) {
          final tutor = _liveTutors[i];
          return PQTutorCard(
            name: tutor.name,
            subject: tutor.subject,
            rating: tutor.rating,
            avatarColor: AppColors.avatarColorFor(tutor.name),
            isLive: tutor.isLive,
            viewerCount: tutor.viewerCount,
            onTap: () => context.push('/tutor-profile/${tutor.id}'),
          );
        },
      ),
    );
  }

  // ── Trending tags ────────────────────────────────────────────────────────────

  Widget _buildTrendingTags() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: _trendingTags.map((tag) {
          final (bg, fg) = switch (tag.tint) {
            _TagTint.violet => (PQTheme.vvMist,    PQTheme.vvSoft),
            _TagTint.cyan   => (PQTheme.cyanLight,  PQTheme.cyan),
            _TagTint.amber  => (PQTheme.amberLight, PQTheme.amber),
          };
          return GestureDetector(
            onTap: () {},
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                tag.label,
                style: GoogleFonts.spaceGrotesk(
                  color: fg,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

// ── Local alias so we don't need a separate import just for avatarColorFor ────

class AppColors {
  static const List<Color> _palette = [
    Color(0xFF6366F1), Color(0xFF8B5CF6), Color(0xFF06B6D4),
    Color(0xFF10B981), Color(0xFFF59E0B), Color(0xFFEF4444),
    Color(0xFFEC4899), Color(0xFF14B8A6),
  ];

  static Color avatarColorFor(String name) {
    final index = name.isNotEmpty ? name.codeUnitAt(0) % _palette.length : 0;
    return _palette[index];
  }
}
