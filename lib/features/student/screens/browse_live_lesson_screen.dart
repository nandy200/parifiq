import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../theme/parifiq_theme.dart';
import '../../../core/widgets/avatar_widget.dart';
import '../../../core/widgets/live_badge.dart';
import '../../tutor/providers/tutor_provider.dart';
import '../../../core/models/models.dart';

class BrowseLiveLessonScreen extends ConsumerStatefulWidget {
  final String lessonId;

  const BrowseLiveLessonScreen({super.key, required this.lessonId});

  @override
  ConsumerState<BrowseLiveLessonScreen> createState() => _BrowseLiveLessonScreenState();
}

class _BrowseLiveLessonScreenState extends ConsumerState<BrowseLiveLessonScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _chatCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _chatCtrl.dispose();
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final messages = ref.watch(liveChatProvider);
    final tutor = MockData.tutors.firstWhere(
      (t) => t.id == widget.lessonId,
      orElse: () => MockData.tutors.first,
    );

    return Scaffold(
      backgroundColor: AppColors.primaryText,
      body: Column(
        children: [
          _buildVideoArea(tutor),
          Expanded(
            child: Container(
              color: PQTheme.lightCard,
              child: Column(
                children: [
                  _buildTabBar(),
                  Expanded(
                    child: TabBarView(
                      controller: _tabController,
                      children: [
                        _buildLiveChatTab(messages),
                        _buildResourcesTab(),
                        _buildStudentsTab(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          _buildBottomBar(),
        ],
      ),
    );
  }

  Widget _buildVideoArea(TutorModel tutor) {
    return Stack(
      children: [
        Container(
          height: 250,
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.avatarColorFor(tutor.name).withOpacity(0.6),
                AppColors.primaryText,
              ],
            ),
          ),
          child: const Center(
            child: Icon(Icons.person, color: Colors.white54, size: 80),
          ),
        ),
        // Top bar
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => context.pop(),
                  child: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
                ),
                const SizedBox(width: 12),
                const Icon(Icons.mic, color: Colors.white70, size: 20),
                const SizedBox(width: 4),
                const Icon(Icons.fullscreen, color: Colors.white70, size: 20),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.remove_red_eye_outlined, color: Colors.white, size: 14),
                      const SizedBox(width: 4),
                      Text(
                        '${tutor.followersFormatted}',
                        style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        // Bottom title bar
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [Colors.black87, Colors.transparent],
              ),
            ),
            child: Row(
              children: [
                AvatarWidget(name: tutor.name, size: 28, showBorder: true),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '${tutor.subject} — ${tutor.name}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                LiveBadge(viewerCount: tutor.viewerCount, mini: true),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTabBar() {
    return Container(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: PQTheme.lightBorder)),
      ),
      child: TabBar(
        controller: _tabController,
        labelStyle: AppTextStyles.labelLarge.copyWith(fontSize: 13),
        unselectedLabelStyle: AppTextStyles.bodySmall,
        labelColor: AppColors.primaryText,
        unselectedLabelColor: PQTheme.vvMid,
        indicatorColor: PQTheme.vvDeep,
        indicatorWeight: 2,
        tabs: const [
          Tab(text: 'Live Chat'),
          Tab(text: 'Resources'),
          Tab(text: 'Students'),
        ],
      ),
    );
  }

  Widget _buildLiveChatTab(List<MessageModel> messages) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: messages.length,
      itemBuilder: (context, i) {
        final msg = messages[i];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AvatarWidget(name: msg.senderName, size: 32),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          msg.senderName,
                          style: AppTextStyles.labelMedium.copyWith(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(width: 8),
                        Text(msg.timeFormatted, style: AppTextStyles.caption),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(msg.content, style: AppTextStyles.bodySmall),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildResourcesTab() {
    final resources = [
      ('📄', 'Integration by Parts - Notes', 'PDF · 2.3 MB'),
      ('📊', 'Practice Problems Set 1', 'PDF · 1.1 MB'),
      ('🔗', 'Khan Academy Reference', 'Link'),
    ];
    return ListView(
      padding: const EdgeInsets.all(16),
      children: resources.map((r) => Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: PQTheme.lightBg,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: PQTheme.lightBorder),
            ),
            child: Row(
              children: [
                Text(r.$1, style: const TextStyle(fontSize: 24)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(r.$2, style: AppTextStyles.titleMedium),
                      Text(r.$3, style: AppTextStyles.caption),
                    ],
                  ),
                ),
                const Icon(Icons.download_outlined, size: 20, color: PQTheme.vvMid),
              ],
            ),
          )).toList(),
    );
  }

  Widget _buildStudentsTab() {
    final students = ['Alex R.', 'Maria K.', 'James T.', 'Sarah J.', 'Kevin L.', 'Emma W.'];
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: students.length,
      itemBuilder: (context, i) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Row(
          children: [
            AvatarWidget(name: students[i], size: 36),
            const SizedBox(width: 12),
            Text(students[i], style: AppTextStyles.titleMedium),
            const Spacer(),
            const Icon(Icons.circle, size: 10, color: AppColors.success),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      color: PQTheme.lightCard,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _chatCtrl,
                    decoration: InputDecoration(
                      hintText: 'Ask a question...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: const BorderSide(color: PQTheme.lightBorder),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: const BorderSide(color: PQTheme.lightBorder),
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      filled: true,
                      fillColor: PQTheme.lightBg,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () {
                    if (_chatCtrl.text.isNotEmpty) {
                      ref.read(liveChatProvider.notifier).addMessage('You', _chatCtrl.text);
                      _chatCtrl.clear();
                    }
                  },
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      color: PQTheme.vvDeep,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.send, color: Colors.white, size: 18),
                  ),
                ),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: SizedBox(
                width: double.infinity,
                height: 48,
                child: OutlinedButton.icon(
                  onPressed: () => context.push('/tutor-profile/${widget.lessonId}'),
                  icon: const Icon(Icons.call, size: 18),
                  label: const Text('Request 1-on-1'),
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                    side: const BorderSide(color: PQTheme.vvSoft, width: 1.5),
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
