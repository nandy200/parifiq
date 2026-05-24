import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/avatar_widget.dart';
import '../../../core/models/models.dart';
import '../../tutor/providers/tutor_provider.dart';
import '../../../theme/parifiq_theme.dart';

class LiveBroadcastingScreen extends ConsumerStatefulWidget {
  const LiveBroadcastingScreen({super.key});

  @override
  ConsumerState<LiveBroadcastingScreen> createState() => _LiveBroadcastingScreenState();
}

class _LiveBroadcastingScreenState extends ConsumerState<LiveBroadcastingScreen> {
  Duration _streamDuration = Duration.zero;
  Timer? _timer;
  bool _isMicOn = true;
  bool _isCameraOn = true;
  final _chatCtrl = TextEditingController();
  int _viewerCount = 0;

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        _streamDuration += const Duration(seconds: 1);
        if (_viewerCount < 142) _viewerCount += 1;
      });
    });
    ref.read(streamViewerCountProvider.notifier).state = 0;
  }

  @override
  void dispose() {
    _timer?.cancel();
    _chatCtrl.dispose();
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);
    super.dispose();
  }

  String _formatDuration(Duration d) {
    final h = d.inHours.toString().padLeft(2, '0');
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$h:$m:$s';
  }

  void _endStream() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('End Stream?'),
        content: Text(
          'Are you sure? Your stream will be saved for replay.',
          style: AppTextStyles.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Continue Streaming'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.live,
              minimumSize: const Size(80, 40),
            ),
            onPressed: () {
              Navigator.pop(ctx);
              ref.read(isTutorLiveProvider.notifier).state = false;
              context.go('/tutor');
            },
            child: const Text('End Stream'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final messages = ref.watch(liveChatProvider);
    final goLiveState = ref.watch(goLiveStateProvider);

    return Scaffold(
      backgroundColor: AppColors.primaryText,
      body: Column(
        children: [
          Expanded(
            flex: 3,
            child: _buildVideoArea(goLiveState.title),
          ),
          Expanded(
            flex: 2,
            child: _buildChatPanel(messages),
          ),
          _buildControls(),
        ],
      ),
    );
  }

  Widget _buildVideoArea(String title) {
    return Stack(
      children: [
        // Camera feed placeholder
        Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF1A1A2E), Color(0xFF16213E)],
            ),
          ),
          child: const Center(
            child: Icon(Icons.person, color: Colors.white24, size: 80),
          ),
        ),

        // Top overlay
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // LIVE badge + timer
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.live,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.circle, size: 8, color: Colors.white),
                      const SizedBox(width: 6),
                      Text(
                        'LIVE · ${_formatDuration(_streamDuration)}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),

                // Viewer count
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: PQTheme.darkCard,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.remove_red_eye_outlined, color: Colors.white, size: 14),
                      const SizedBox(width: 4),
                      Text(
                        '$_viewerCount',
                        style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: _endStream,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.live,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'End Stream',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        // Bottom title
        Positioned(
          bottom: 12,
          left: 16,
          right: 16,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title.isNotEmpty ? title : 'Live Stream',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildChatPanel(List<MessageModel> messages) {
    return Container(
      color: PQTheme.darkCard,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Row(
              children: [
                const Icon(Icons.chat_bubble_outline, size: 16, color: PQTheme.vvMid),
                const SizedBox(width: 6),
                Text('Live Chat', style: AppTextStyles.headlineSmall),
                const Spacer(),
                Text('$_viewerCount watching', style: AppTextStyles.caption),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              reverse: true,
              itemCount: messages.length,
              itemBuilder: (context, i) {
                final msg = messages[messages.length - 1 - i];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AvatarWidget(name: msg.senderName, size: 24),
                      const SizedBox(width: 8),
                      Expanded(
                        child: RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: '${msg.senderName}  ',
                                style: AppTextStyles.labelMedium.copyWith(fontWeight: FontWeight.w700, color: PQTheme.vvSoft),
                              ),
                              TextSpan(
                                text: msg.content,
                                style: AppTextStyles.bodySmall.copyWith(color: PQTheme.white60),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _chatCtrl,
                    decoration: InputDecoration(
                      hintText: 'Say something to viewers...',
                      filled: true,
                      fillColor: PQTheme.darkElevated,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: const BorderSide(color: PQTheme.vvSoft),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: const BorderSide(color: PQTheme.vvSoft),
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () {
                    if (_chatCtrl.text.isNotEmpty) {
                      ref.read(liveChatProvider.notifier).addMessage('You (Tutor)', _chatCtrl.text);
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
        ],
      ),
    );
  }

  Widget _buildControls() {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: const BoxDecoration(
          color: PQTheme.darkCard,
          border: Border(top: BorderSide(color: PQTheme.white08)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _ControlBtn(
              icon: _isMicOn ? Icons.mic : Icons.mic_off,
              label: _isMicOn ? 'Mic On' : 'Mic Off',
              isActive: _isMicOn,
              onTap: () => setState(() => _isMicOn = !_isMicOn),
            ),
            _ControlBtn(
              icon: _isCameraOn ? Icons.videocam : Icons.videocam_off,
              label: _isCameraOn ? 'Cam On' : 'Cam Off',
              isActive: _isCameraOn,
              onTap: () => setState(() => _isCameraOn = !_isCameraOn),
            ),
            _ControlBtn(
              icon: Icons.screen_share_outlined,
              label: 'Share',
              isActive: false,
              onTap: () {},
            ),
            _ControlBtn(
              icon: Icons.call_end,
              label: 'End',
              isActive: false,
              isDestructive: true,
              onTap: _endStream,
            ),
          ],
        ),
      ),
    );
  }
}

class _ControlBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final bool isDestructive;
  final VoidCallback onTap;

  const _ControlBtn({
    required this.icon,
    required this.label,
    required this.isActive,
    this.isDestructive = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color iconColor;
    if (isDestructive) {
      bg = AppColors.live;
      iconColor = Colors.white;
    } else if (!isActive) {
      bg = PQTheme.darkSurface;
      iconColor = PQTheme.white60;
    } else {
      bg = PQTheme.darkElevated;
      iconColor = AppColors.primaryText;
    }

    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          const SizedBox(height: 4),
          Text(label, style: AppTextStyles.caption.copyWith(fontSize: 10)),
        ],
      ),
    );
  }
}
