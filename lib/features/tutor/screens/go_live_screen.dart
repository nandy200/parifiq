import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../providers/tutor_provider.dart';
import '../../../theme/parifiq_theme.dart';

const _subjects = [
  'Mathematics', 'Physics', 'Chemistry', 'Computer Science',
  'Biology', 'History', 'Languages', 'Design', 'Economics', 'Music'
];

class GoLiveScreen extends ConsumerStatefulWidget {
  const GoLiveScreen({super.key});

  @override
  ConsumerState<GoLiveScreen> createState() => _GoLiveScreenState();
}

class _GoLiveScreenState extends ConsumerState<GoLiveScreen> {
  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  String? _selectedSubject;
  bool _allowChat = true;
  bool _enableRecording = true;

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  Future<void> _startStream() async {
    if (_titleCtrl.text.isEmpty || _selectedSubject == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill in the title and select a subject'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    ref.read(goLiveStateProvider.notifier).setTitle(_titleCtrl.text);
    ref.read(goLiveStateProvider.notifier).setSubject(_selectedSubject!);
    ref.read(goLiveStateProvider.notifier).setDescription(_descCtrl.text);

    await ref.read(goLiveStateProvider.notifier).startStream();
    ref.read(isTutorLiveProvider.notifier).state = true;
    ref.read(streamViewerCountProvider.notifier).state = 0;

    if (mounted) {
      context.go('/live-broadcasting');
    }
  }

  @override
  Widget build(BuildContext context) {
    final goLiveState = ref.watch(goLiveStateProvider);

    return Scaffold(
      backgroundColor: PQTheme.darkBg,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => context.pop(),
        ),
        title: const Text('Start Live Stream'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: TextButton(
              onPressed: () {},
              child: Text(
                'Preview',
                style: AppTextStyles.labelLarge.copyWith(color: PQTheme.vvPrimary),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Camera preview
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                color: PQTheme.darkSurface,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.videocam_outlined, color: Colors.white54, size: 48),
                  const SizedBox(height: 8),
                  Text(
                    'Camera Preview',
                    style: AppTextStyles.bodySmall.copyWith(color: Colors.white54),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            AppTextField(
              label: 'Stream Title',
              hint: 'E.g. Advanced Calculus: Integration by Parts',
              controller: _titleCtrl,
              prefixIcon: const Icon(Icons.title, size: 18),
            ),
            const SizedBox(height: 16),

            AppTextField(
              label: 'Description',
              hint: 'Tell students what you\'ll cover...',
              controller: _descCtrl,
              maxLines: 3,
            ),
            const SizedBox(height: 16),

            Text('Subject', style: AppTextStyles.labelLarge),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _subjects.map((subject) {
                final isSelected = _selectedSubject == subject;
                return GestureDetector(
                  onTap: () => setState(() => _selectedSubject = subject),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: isSelected ? PQTheme.vvDeep : PQTheme.darkElevated,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isSelected ? PQTheme.vvDeep : PQTheme.white08,
                      ),
                    ),
                    child: Text(
                      subject,
                      style: AppTextStyles.labelMedium.copyWith(
                        color: isSelected ? Colors.white : PQTheme.white30,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),

            Text('Stream Settings', style: AppTextStyles.headlineSmall),
            const SizedBox(height: 12),

            _ToggleSetting(
              label: 'Allow Live Chat',
              subtitle: 'Students can send messages during your stream',
              icon: Icons.chat_bubble_outline,
              value: _allowChat,
              onChanged: (v) => setState(() => _allowChat = v),
            ),
            const SizedBox(height: 8),
            _ToggleSetting(
              label: 'Auto-Record Stream',
              subtitle: 'Save to your video library for replay',
              icon: Icons.fiber_manual_record_outlined,
              value: _enableRecording,
              onChanged: (v) => setState(() => _enableRecording = v),
            ),
            const SizedBox(height: 32),

            AppButton(
              label: 'Go Live',
              isLoading: goLiveState.isStarting,
              onTap: _startStream,
              backgroundColor: PQTheme.vvPrimary,
              icon: const Icon(Icons.cast, color: Colors.white, size: 18),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _ToggleSetting extends StatelessWidget {
  final String label;
  final String subtitle;
  final IconData icon;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _ToggleSetting({
    required this.label,
    required this.subtitle,
    required this.icon,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: PQTheme.darkCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: PQTheme.white08),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: PQTheme.darkElevated,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 20, color: PQTheme.white60),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: AppTextStyles.titleMedium),
                Text(subtitle, style: AppTextStyles.caption, maxLines: 1, overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
          Switch(
                value: value,
                onChanged: onChanged,
                activeTrackColor: PQTheme.vvDeep,
                inactiveTrackColor: PQTheme.vvSoft,
              ),
        ],
      ),
    );
  }
}
