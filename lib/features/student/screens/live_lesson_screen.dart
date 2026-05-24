import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/avatar_widget.dart';
import '../../../core/widgets/live_badge.dart';
import '../../../core/models/models.dart';
import '../../tutor/providers/tutor_provider.dart';
import '../../../theme/parifiq_theme.dart';

class LiveLessonScreen extends ConsumerStatefulWidget {
  final String lessonId;

  const LiveLessonScreen({super.key, required this.lessonId});

  @override
  ConsumerState<LiveLessonScreen> createState() => _LiveLessonScreenState();
}

class _LiveLessonScreenState extends ConsumerState<LiveLessonScreen> {
  final _chatCtrl = TextEditingController();
  bool _isSubscribed = false;
  bool _isLiked = false;
  int _likeCount = 418;

  @override
  void dispose() {
    _chatCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final messages = ref.watch(liveChatProvider);
    final tutor = MockData.tutors.firstWhere((t) => t.id == widget.lessonId,
        orElse: () => MockData.tutors.first);

    return Scaffold(
      backgroundColor: PQTheme.lightBg,
      body: SafeArea(
        child: Column(
          children: [
            // Video player
            _buildVideoPlayer(tutor),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildLessonInfo(tutor),
                    const SizedBox(height: 16),
                    _buildActionRow(tutor),
                    const Divider(height: 24),
                    _buildLiveChat(messages),
                  ],
                ),
              ),
            ),

            _buildChatInput(),
            _buildTipRow(),
          ],
        ),
      ),
    );
  }

  Widget _buildVideoPlayer(TutorModel tutor) {
    return Stack(
      children: [
        Container(
          height: 220,
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.avatarColorFor(tutor.name).withOpacity(0.7),
                AppColors.primaryText,
              ],
            ),
          ),
          child: const Center(
            child: Icon(Icons.play_circle_fill, color: Colors.white70, size: 56),
          ),
        ),
        Positioned(
          top: 12,
          left: 12,
          child: GestureDetector(
            onTap: () => context.pop(),
            child: Container(
              width: 36,
              height: 36,
              decoration: const BoxDecoration(
                color: Colors.black54,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 16),
            ),
          ),
        ),
        Positioned(
          top: 12,
          left: 64,
          child: LiveBadge(viewerCount: tutor.viewerCount),
        ),
        Positioned(
          top: 12,
          right: 12,
          child: GestureDetector(
            onTap: () => context.push('/browse-live/${tutor.id}'),
            child: Container(
              width: 36,
              height: 36,
              decoration: const BoxDecoration(
                color: Colors.black54,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.fullscreen, color: Colors.white, size: 20),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLessonInfo(TutorModel tutor) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            'Advanced Calculus:\nIntegration by Parts',
            style: AppTextStyles.headlineMedium,
          ),
        ),
        const SizedBox(width: 12),
        GestureDetector(
          onTap: () => setState(() => _isSubscribed = !_isSubscribed),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: _isSubscribed ? AppColors.success : PQTheme.vvDeep,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              _isSubscribed ? 'Subscribed' : 'Subscribe',
              style: AppTextStyles.labelLarge.copyWith(color: Colors.white, fontSize: 13),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActionRow(TutorModel tutor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            AvatarWidget(name: tutor.name, size: 36),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(tutor.name, style: AppTextStyles.titleLarge),
                  Row(
                    children: [
                      Text(tutor.subject, style: AppTextStyles.caption),
                      const SizedBox(width: 6),
                      const Icon(Icons.star, size: 12, color: AppColors.warning),
                      const SizedBox(width: 2),
                      Text('${tutor.rating}', style: AppTextStyles.caption),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _ActionChip(
                icon: Icons.favorite_border,
                activeIcon: Icons.favorite,
                label: '$_likeCount',
                isActive: _isLiked,
                activeColor: AppColors.live,
                onTap: () => setState(() {
                  _isLiked = !_isLiked;
                  _likeCount += _isLiked ? 1 : -1;
                }),
              ),
              const SizedBox(width: 8),
              _ActionChip(
                icon: Icons.description_outlined,
                label: 'Resources',
                onTap: () {},
              ),
              const SizedBox(width: 8),
              _ActionChip(
                icon: Icons.video_call_outlined,
                label: 'Book 1-on-1',
                onTap: () => context.push('/tutor-profile/${tutor.id}'),
              ),
              const SizedBox(width: 8),
              _ActionChip(
                icon: Icons.share_outlined,
                label: 'Share',
                onTap: () {},
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLiveChat(List<MessageModel> messages) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: const BoxDecoration(color: AppColors.live, shape: BoxShape.circle),
            ),
            const SizedBox(width: 6),
            Text('LIVE CHAT', style: AppTextStyles.overline),
            const Spacer(),
            const Icon(Icons.tune, size: 16, color: PQTheme.vvMid),
          ],
        ),
        const SizedBox(height: 12),
        ...messages.map((msg) => _ChatMessage(message: msg)),
        Container(
          margin: const EdgeInsets.only(top: 8),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.successLight,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              const Icon(Icons.person_add_outlined, size: 16, color: AppColors.success),
              const SizedBox(width: 8),
              Text(
                'Kevin just subscribed for 3 months!',
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.success,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 80),
      ],
    );
  }

  Widget _buildChatInput() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: PQTheme.lightBorder)),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _chatCtrl,
              style: AppTextStyles.bodyMedium,
              decoration: const InputDecoration(
                hintText: 'Say something...',
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              if (_chatCtrl.text.isNotEmpty) {
                ref.read(liveChatProvider.notifier).addMessage('You', _chatCtrl.text);
                _chatCtrl.clear();
              }
            },
            child: Container(
              width: 36,
              height: 36,
              decoration: const BoxDecoration(
                color: PQTheme.vvDeep,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.send, color: Colors.white, size: 16),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTipRow() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      color: AppColors.surface,
      child: Row(
        children: [
          Text('Tip the tutor:', style: AppTextStyles.bodySmall),
          const SizedBox(width: 12),
          ...[5, 10, 25].map((amount) => Padding(
                padding: const EdgeInsets.only(right: 8),
                child: GestureDetector(
                  onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Tipped \$$amount! 🎉'),
                      backgroundColor: AppColors.success,
                    ),
                  ),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: PQTheme.lightBg,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: PQTheme.vvSoft),
                    ),
                    child: Text('\$$amount', style: AppTextStyles.labelMedium),
                  ),
                ),
              )),
        ],
      ),
    );
  }
}

class _ActionChip extends StatelessWidget {
  final IconData icon;
  final IconData? activeIcon;
  final String label;
  final bool isActive;
  final Color? activeColor;
  final VoidCallback onTap;

  const _ActionChip({
    required this.icon,
    this.activeIcon,
    required this.label,
    this.isActive = false,
    this.activeColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = isActive && activeColor != null ? activeColor! : AppColors.primaryText;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: PQTheme.lightBg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: PQTheme.vvSoft),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(isActive && activeIcon != null ? activeIcon! : icon, size: 16, color: color),
            const SizedBox(width: 6),
            Text(label, style: AppTextStyles.labelMedium.copyWith(color: color)),
          ],
        ),
      ),
    );
  }
}

class _ChatMessage extends StatelessWidget {
  final MessageModel message;

  const _ChatMessage({required this.message});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AvatarWidget(name: message.senderName, size: 28),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      message.senderName,
                      style: AppTextStyles.labelMedium.copyWith(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(width: 6),
                    Text(message.timeFormatted, style: AppTextStyles.caption),
                  ],
                ),
                const SizedBox(height: 2),
                Text(message.content, style: AppTextStyles.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
