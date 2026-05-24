import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/models/models.dart';
import '../providers/student_provider.dart';
import '../../../theme/parifiq_theme.dart';

const _libraryTabs = ['All Lessons', 'Math', 'Science', 'Design'];

class VideoLibraryScreen extends ConsumerStatefulWidget {
  const VideoLibraryScreen({super.key});

  @override
  ConsumerState<VideoLibraryScreen> createState() => _VideoLibraryScreenState();
}

class _VideoLibraryScreenState extends ConsumerState<VideoLibraryScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _libraryTabs.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lessons = ref.watch(recentLessonsProvider);
    final continueWatching = lessons.first;

    return Scaffold(
      backgroundColor: PQTheme.lightBg,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildTabBar(),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: List.generate(
                  _libraryTabs.length,
                  (i) => _buildTabContent(continueWatching, lessons),
                ),
              ),
            ),
            _buildBottomStats(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => context.pop(),
            child: const Icon(Icons.arrow_back_ios_new, size: 20),
          ),
          const SizedBox(width: 12),
          Text('My Library', style: AppTextStyles.headlineLarge),
          const Spacer(),
          const Icon(Icons.search, size: 22),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      height: 40,
      decoration: BoxDecoration(
        color: PQTheme.vvPale,
        borderRadius: BorderRadius.circular(10),
      ),
      child: TabBar(
        controller: _tabController,
        dividerColor: Colors.transparent,
        indicator: BoxDecoration(
          color: PQTheme.vvMid,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: AppColors.cardShadow,
              blurRadius: 4,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        labelStyle: AppTextStyles.labelMedium.copyWith(fontWeight: FontWeight.w600),
        unselectedLabelStyle: AppTextStyles.labelMedium,
        labelColor: Colors.white,
        unselectedLabelColor: PQTheme.vvMid,
        tabs: _libraryTabs.map((t) => Tab(text: t)).toList(),
        padding: const EdgeInsets.all(3),
      ),
    );
  }

  Widget _buildTabContent(LessonModel continueWatching, List<LessonModel> lessons) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Continue Watching', style: AppTextStyles.headlineSmall),
          const SizedBox(height: 12),
          _ContinueWatchingCard(lesson: continueWatching),
          const SizedBox(height: 24),
          Text('Recent Lessons', style: AppTextStyles.headlineSmall),
          const SizedBox(height: 12),
          ...lessons.skip(1).map((lesson) => _VideoListItem(lesson: lesson)),
        ],
      ),
    );
  }

  Widget _buildBottomStats() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: PQTheme.lightCard,
        border: Border(top: BorderSide(color: PQTheme.lightBorder)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _LibraryStat(value: '24', label: 'Lessons'),
              _LibraryStat(value: '180', label: 'Watched'),
              _LibraryStat(
                value: '80%',
                label: 'Complete',
                color: AppColors.success,
              ),
            ],
          ),
          const SizedBox(height: 12),
          AppButton(
            label: 'Browse Live Lessons',
            onTap: () => context.go('/student/browse'),
            icon: const Icon(Icons.live_tv, color: Colors.white, size: 18),
            backgroundColor: PQTheme.vvDeep,
          ),
        ],
      ),
    );
  }
}

class _ContinueWatchingCard extends StatelessWidget {
  final LessonModel lesson;

  const _ContinueWatchingCard({required this.lesson});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: PQTheme.lightBorder),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  height: 180,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        PQTheme.vvMid.withOpacity(0.3),
                        AppColors.primaryText,
                      ],
                    ),
                  ),
                  child: const Center(
                    child: Icon(Icons.play_circle_fill, color: Colors.white60, size: 56),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: ClipRRect(
                    borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(0), bottomRight: Radius.circular(0)),
                    child: LinearProgressIndicator(
                      value: 0.65,
                      backgroundColor: Colors.white30,
                      valueColor: const AlwaysStoppedAnimation(Colors.white),
                      minHeight: 3,
                    ),
                  ),
                ),
                Positioned(
                  bottom: 10,
                  right: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xBF000000),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      lesson.durationFormatted,
                      style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(lesson.title, style: AppTextStyles.titleLarge),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.person_outline, size: 13, color: PQTheme.vvMid),
                      const SizedBox(width: 4),
                      Text(lesson.tutorName, style: AppTextStyles.caption),
                      const SizedBox(width: 12),
                      const Icon(Icons.remove_red_eye_outlined, size: 13, color: PQTheme.vvMid),
                      const SizedBox(width: 4),
                      Text('${lesson.viewerCountFormatted} views', style: AppTextStyles.caption),
                    ],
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

class _VideoListItem extends StatelessWidget {
  final LessonModel lesson;

  const _VideoListItem({required this.lesson});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                width: 120,
                height: 72,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.avatarColorFor(lesson.tutorName).withOpacity(0.5),
                      AppColors.primaryText,
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: 4,
                right: 4,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.75),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    lesson.durationFormatted,
                    style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(lesson.title, style: AppTextStyles.titleMedium, maxLines: 2, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 4),
                Text(lesson.subject, style: AppTextStyles.caption),
                const SizedBox(height: 2),
                Row(
                  children: [
                    const Icon(Icons.remove_red_eye_outlined, size: 11, color: PQTheme.vvMid),
                    const SizedBox(width: 3),
                    Text('${lesson.viewerCountFormatted} views', style: AppTextStyles.caption.copyWith(fontSize: 10)),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.more_vert, size: 18, color: PQTheme.vvMid),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}

class _LibraryStat extends StatelessWidget {
  final String value;
  final String label;
  final Color? color;

  const _LibraryStat({required this.value, required this.label, this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: AppTextStyles.headlineMedium.copyWith(
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
        Text(label, style: AppTextStyles.caption),
      ],
    );
  }
}
