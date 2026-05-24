import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/avatar_widget.dart';
import '../../../core/models/models.dart';
import '../providers/student_provider.dart';
import '../../../theme/parifiq_theme.dart';

class MessagesScreen extends ConsumerStatefulWidget {
  final String tutorId;

  const MessagesScreen({super.key, required this.tutorId});

  @override
  ConsumerState<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends ConsumerState<MessagesScreen> {
  final _inputCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();
  bool _isTyping = true;

  @override
  void dispose() {
    _inputCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final text = _inputCtrl.text.trim();
    if (text.isEmpty) return;
    ref.read(messagesProvider(widget.tutorId).notifier).sendMessage(text);
    _inputCtrl.clear();
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollCtrl.hasClients) {
        _scrollCtrl.animateTo(
          _scrollCtrl.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final messages = ref.watch(messagesProvider(widget.tutorId));
    final tutor = MockData.tutors.firstWhere(
      (t) => t.id == widget.tutorId,
      orElse: () => MockData.tutors.last,
    );

    return Scaffold(
      backgroundColor: PQTheme.lightBg,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(tutor),
            Expanded(
              child: _buildMessageList(messages),
            ),
            if (_isTyping) _buildTypingIndicator(tutor),
            _buildActionBar(),
            _buildInputBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(TutorModel tutor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: PQTheme.lightBorder)),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => context.pop(),
            child: const Icon(Icons.arrow_back_ios_new, size: 20),
          ),
          const SizedBox(width: 12),
          AvatarWidget(name: tutor.name, size: 40, showOnline: true),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(tutor.name, style: AppTextStyles.headlineSmall),
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: AppColors.success,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Online · ${tutor.subject}',
                      style: AppTextStyles.caption.copyWith(color: AppColors.success),
                    ),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.videocam_outlined, size: 22),
            onPressed: () => context.push('/video-call/${tutor.id}'),
          ),
          IconButton(
            icon: const Icon(Icons.info_outline, size: 22),
            onPressed: () => context.push('/tutor-profile/${tutor.id}'),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageList(List<MessageModel> messages) {
    return ListView.builder(
      controller: _scrollCtrl,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      itemCount: messages.length + 1,
      itemBuilder: (context, i) {
        if (i == 0) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Center(
              child: Text('TODAY', style: AppTextStyles.overline),
            ),
          );
        }
        final msg = messages[i - 1];
        return _MessageBubble(message: msg);
      },
    );
  }

  Widget _buildTypingIndicator(TutorModel tutor) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        children: [
          AvatarWidget(name: tutor.name, size: 24),
          const SizedBox(width: 8),
          Text(
            '${tutor.name.split(' ').first} is typing...',
            style: AppTextStyles.caption.copyWith(fontStyle: FontStyle.italic),
          ),
          const SizedBox(width: 6),
          const _TypingDots(),
        ],
      ),
    );
  }

  Widget _buildActionBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            _ActionButton(icon: Icons.call, label: 'Request Call', onTap: () {}),
            const SizedBox(width: 8),
            _ActionButton(icon: Icons.description_outlined, label: 'Send File', onTap: () {}),
            const SizedBox(width: 8),
            _ActionButton(icon: Icons.calendar_today_outlined, label: 'Schedule', onTap: () {}),
          ],
        ),
      ),
    );
  }

  Widget _buildInputBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: PQTheme.lightBorder)),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {},
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: PQTheme.lightBorder),
              ),
              child: const Icon(Icons.add, size: 18, color: PQTheme.vvMid),
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () {},
            child: const Icon(Icons.sentiment_satisfied_outlined, size: 22, color: PQTheme.vvMid),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: _inputCtrl,
              onChanged: (_) => setState(() {}),
              style: AppTextStyles.bodyMedium,
              decoration: InputDecoration(
                hintText: 'Message ${MockData.tutors.firstWhere((t) => t.id == widget.tutorId, orElse: () => MockData.tutors.last).name.split(' ').last}...',
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: _sendMessage,
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: _inputCtrl.text.isNotEmpty ? PQTheme.vvDeep : PQTheme.lightBorder,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.send, color: Colors.white, size: 16),
            ),
          ),
        ],
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  final MessageModel message;

  const _MessageBubble({required this.message});

  @override
  Widget build(BuildContext context) {
    final isMe = message.isMe;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Container(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.72,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: isMe ? PQTheme.vvDeep : PQTheme.lightBg,
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(18),
                topRight: const Radius.circular(18),
                bottomLeft: Radius.circular(isMe ? 18 : 4),
                bottomRight: Radius.circular(isMe ? 4 : 18),
              ),
              border: isMe ? null : Border.all(color: PQTheme.lightBorder),
            ),
            child: Text(
              message.content,
              style: AppTextStyles.bodyMedium.copyWith(
                color: isMe ? Colors.white : AppColors.primaryText,
                height: 1.4,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            message.timeFormatted,
            style: AppTextStyles.caption.copyWith(fontSize: 10, color: PQTheme.vvMid),
          ),
        ],
      ),
    );
  }
}

class _TypingDots extends StatefulWidget {
  const _TypingDots();

  @override
  State<_TypingDots> createState() => _TypingDotsState();
}

class _TypingDotsState extends State<_TypingDots> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, __) => Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(3, (i) {
          final delay = i * 0.33;
          final value = ((_controller.value - delay).clamp(0.0, 1.0) * 2 * 3.14159).abs();
          final opacity = (0.3 + 0.7 * (1 - (value / 3.14159 - 0.5).abs() * 2).clamp(0.0, 1.0));
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 1.5),
            child: Container(
              width: 5,
              height: 5,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: PQTheme.vvMid.withOpacity(opacity),
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionButton({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: PQTheme.lightBorder),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: PQTheme.vvMid),
            const SizedBox(width: 6),
            Text(label, style: AppTextStyles.labelMedium),
          ],
        ),
      ),
    );
  }
}
