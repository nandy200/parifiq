import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../theme/parifiq_theme.dart';

class VideoCallScreen extends StatefulWidget {
  final String callId;

  const VideoCallScreen({super.key, required this.callId});

  @override
  State<VideoCallScreen> createState() => _VideoCallScreenState();
}

class _VideoCallScreenState extends State<VideoCallScreen> {
  bool _isMicOn = true;
  bool _isCameraOn = true;
  bool _isScreenSharing = true;
  Duration _callDuration = const Duration(minutes: 42, seconds: 15);
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() => _callDuration += const Duration(seconds: 1));
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);
    super.dispose();
  }

  String _formatDuration(Duration d) {
    final h = d.inHours.toString().padLeft(2, '0');
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$h:$m:$s';
  }

  void _endCall() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('End Call?'),
        content: Text(
          'Are you sure you want to end this session?',
          style: AppTextStyles.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.live,
              minimumSize: const Size(80, 40),
            ),
            onPressed: () {
              Navigator.pop(ctx);
              context.pop();
            },
            child: const Text('End Call'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Whiteboard background — screen sharing content
          Container(
            decoration: const BoxDecoration(color: Color(0xFFF8F9FA)),
            child: CustomPaint(
              painter: _WhiteboardPainter(),
              size: Size.infinite,
            ),
          ),

          // Top overlay
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                children: [
                  // Screen sharing indicator
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: PQTheme.vvPale,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: PQTheme.vvMid,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'Screen sharing active',
                          style: AppTextStyles.caption.copyWith(color: PQTheme.vvMid),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                      child: const Icon(Icons.settings_outlined, size: 18),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Live badge + title
          Positioned(
            top: MediaQuery.of(context).padding.top + 60,
            left: 20,
            right: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppColors.live,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        'LIVE · ${_formatDuration(_callDuration)}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  'Advanced Calculus: Limits',
                  style: AppTextStyles.headlineMedium,
                ),
              ],
            ),
          ),

          // Floating action buttons (right side)
          Positioned(
            right: 16,
            bottom: 160,
            child: Column(
              children: [
                _FloatingControl(
                  icon: Icons.chat_bubble_outline,
                  onTap: () {},
                ),
                const SizedBox(height: 12),
                _FloatingControl(
                  icon: Icons.stop_circle_outlined,
                  color: AppColors.live.withOpacity(0.15),
                  iconColor: AppColors.live,
                  onTap: _endCall,
                ),
                const SizedBox(height: 12),
                _FloatingControl(
                  icon: Icons.people_outline,
                  onTap: () {},
                ),
              ],
            ),
          ),

          // Bottom controls
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              top: false,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  border: Border(top: BorderSide(color: PQTheme.lightBorder)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _ControlButton(
                      icon: _isMicOn ? Icons.mic : Icons.mic_off,
                      isActive: _isMicOn,
                      label: _isMicOn ? 'Mute' : 'Unmute',
                      onTap: () => setState(() => _isMicOn = !_isMicOn),
                    ),
                    _ControlButton(
                      icon: _isCameraOn ? Icons.videocam : Icons.videocam_off,
                      isActive: _isCameraOn,
                      label: _isCameraOn ? 'Camera' : 'No Cam',
                      onTap: () => setState(() => _isCameraOn = !_isCameraOn),
                    ),
                    _ControlButton(
                      icon: Icons.screen_share_outlined,
                      isActive: _isScreenSharing,
                      label: 'Screen',
                      onTap: () => setState(() => _isScreenSharing = !_isScreenSharing),
                    ),
                    _ControlButton(
                      icon: Icons.call_end,
                      isActive: false,
                      label: 'End',
                      isDestructive: true,
                      onTap: _endCall,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FloatingControl extends StatelessWidget {
  final IconData icon;
  final Color? color;
  final Color? iconColor;
  final VoidCallback onTap;

  const _FloatingControl({
    required this.icon,
    this.color,
    this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: color ?? Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.12),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(icon, size: 20, color: iconColor ?? AppColors.primaryText),
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  final IconData icon;
  final bool isActive;
  final String label;
  final bool isDestructive;
  final VoidCallback onTap;

  const _ControlButton({
    required this.icon,
    required this.isActive,
    required this.label,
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
      bg = PQTheme.vvSoft;
      iconColor = PQTheme.vvMid;
    } else {
      bg = PQTheme.lightBg;
      iconColor = AppColors.primaryText;
    }

    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: bg,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          const SizedBox(height: 6),
          Text(label, style: AppTextStyles.caption.copyWith(fontSize: 10)),
        ],
      ),
    );
  }
}

class _WhiteboardPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFCCCCCC)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    // Simulate whiteboard sketch marks
    final paths = [
      [Offset(size.width * 0.2, size.height * 0.3), Offset(size.width * 0.4, size.height * 0.32)],
      [Offset(size.width * 0.3, size.height * 0.4), Offset(size.width * 0.5, size.height * 0.38)],
      [Offset(size.width * 0.4, size.height * 0.5), Offset(size.width * 0.6, size.height * 0.45)],
      [Offset(size.width * 0.15, size.height * 0.55), Offset(size.width * 0.25, size.height * 0.6)],
      [Offset(size.width * 0.6, size.height * 0.55), Offset(size.width * 0.75, size.height * 0.5)],
    ];

    for (final path in paths) {
      canvas.drawLine(path[0], path[1], paint);
    }
  }

  @override
  bool shouldRepaint(_) => false;
}
