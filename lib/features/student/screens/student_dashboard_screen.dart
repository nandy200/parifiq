import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/avatar_widget.dart';
import '../../../core/widgets/live_badge.dart';
import '../../../core/models/models.dart';
import '../providers/student_provider.dart';
import '../../auth/providers/auth_provider.dart';
import '../../../theme/parifiq_theme.dart';

class StudentDashboardScreen extends ConsumerStatefulWidget {
  const StudentDashboardScreen({super.key});

  @override
  ConsumerState<StudentDashboardScreen> createState() => _StudentDashboardScreenState();
}

class _StudentDashboardScreenState extends ConsumerState<StudentDashboardScreen> {
  Timer? _timer;
  Duration _countdown = const Duration(hours: 2, minutes: 14, seconds: 55);

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_countdown.inSeconds > 0) {
        setState(() => _countdown -= const Duration(seconds: 1));
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _formatCountdown(Duration d) {
    final h = d.inHours.toString().padLeft(2, '0');
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$h:$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authProvider).user;
    final liveTutors = ref.watch(liveTutorsProvider);
    final upcomingCalls = ref.watch(upcomingCallsProvider);

    return Scaffold(
      backgroundColor: PQTheme.lightBg,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _buildHeader(user)),
            SliverToBoxAdapter(child: _buildCountdownCard()),
            SliverToBoxAdapter(child: _buildWeeklyGoal()),
            SliverToBoxAdapter(child: _buildLiveTutors(liveTutors)),
            SliverToBoxAdapter(child: _buildUpcomingCalls(upcomingCalls)),
            SliverToBoxAdapter(child: _buildRecommendation()),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(UserModel? user) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'LEARNING CENTER',
                  style: AppTextStyles.overline,
                ),
                const SizedBox(height: 2),
                Text(
                  'Welcome, ${user?.name.split(' ').first ?? 'Alex'}',
                  style: AppTextStyles.headlineLarge,
                ),
              ],
            ),
          ),
          AvatarWidget(
            name: user?.name ?? 'Alex',
            size: 40,
          ),
        ],
      ),
    );
  }

  Widget _buildCountdownCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: PQTheme.vvDeep,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            const Icon(Icons.timer_outlined, color: Colors.white70, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'NEXT STREAM STARTS IN',
                    style: AppTextStyles.overline.copyWith(color: Colors.white54),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _formatCountdown(_countdown),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Inter',
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('Remaining', style: AppTextStyles.bodySmall.copyWith(color: Colors.white54)),
                const SizedBox(height: 8),
                SizedBox(
                  width: 60,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: 0.72,
                      backgroundColor: Colors.white24,
                      valueColor: const AlwaysStoppedAnimation(Colors.white),
                      minHeight: 4,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWeeklyGoal() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: PQTheme.lightBorder),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text('WEEKLY GOAL', style: AppTextStyles.overline),
                const Spacer(),
                Text(
                  '75%',
                  style: AppTextStyles.labelLarge.copyWith(color: AppColors.accent),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: 0.75,
                backgroundColor: PQTheme.lightBorder,
                valueColor: const AlwaysStoppedAnimation(AppColors.accent),
                minHeight: 6,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: _StatPill(label: 'Watch Time', value: '12.5h')),
                const SizedBox(width: 12),
                Expanded(child: _StatPill(label: 'Sessions', value: '4')),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLiveTutors(List<TutorModel> tutors) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
          child: Row(
            children: [
              Text('LIVE TUTORS', style: AppTextStyles.headlineSmall.copyWith(color: PQTheme.vvMid)),
              const Spacer(),
              GestureDetector(
                onTap: () => context.go('/student/browse'),
                child: Text(
                  'See All',
                  style: AppTextStyles.labelMedium.copyWith(
                    color: PQTheme.vvDeep,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 180,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: tutors.length,
            itemBuilder: (context, i) => _LiveTutorCard(
              tutor: tutors[i],
              onTap: () => context.push('/live-lesson/${tutors[i].id}'),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildUpcomingCalls(List<CallBooking> calls) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
          child: Text('UPCOMING 1-ON-1 CALLS', style: AppTextStyles.headlineSmall.copyWith(color: PQTheme.vvMid)),
        ),
        ...calls.map((call) => _CallListTile(
              booking: call,
              onJoin: () => context.push('/video-call/${call.id}'),
            )),
      ],
    );
  }

  Widget _buildRecommendation() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: GestureDetector(
        onTap: () => context.push('/student/browse/find-tutor'),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: PQTheme.vvPale,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: PQTheme.vvSoft),
          ),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: const BoxDecoration(
                  color: AppColors.accent,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.add, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('New Path: Linear Algebra', style: AppTextStyles.titleLarge),
                    Text(
                      'Based on your interest in Physics',
                      style: AppTextStyles.bodySmall,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: PQTheme.vvMid),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  final String label;
  final String value;

  const _StatPill({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: AppTextStyles.headlineMedium.copyWith(fontWeight: FontWeight.w700),
        ),
        Text(label, style: AppTextStyles.caption),
      ],
    );
  }
}

class _LiveTutorCard extends StatelessWidget {
  final TutorModel tutor;
  final VoidCallback onTap;

  const _LiveTutorCard({required this.tutor, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 150,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: PQTheme.lightBorder),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  height: 100,
                  decoration: BoxDecoration(
                    color: AppColors.primaryText,
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(13)),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        AppColors.avatarColorFor(tutor.name),
                        AppColors.avatarColorFor(tutor.name).withOpacity(0.6),
                      ],
                    ),
                  ),
                  child: Center(
                    child: AvatarWidget(name: tutor.name, size: 44, showBorder: true),
                  ),
                ),
                Positioned(
                  top: 8,
                  left: 8,
                  child: LiveBadge(viewerCount: tutor.viewerCount, mini: true),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tutor.subject,
                    style: AppTextStyles.titleMedium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    tutor.name,
                    style: AppTextStyles.caption,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.people_outline, size: 12, color: PQTheme.vvMid),
                      const SizedBox(width: 4),
                      Text(
                        '${tutor.followersFormatted} watching',
                        style: AppTextStyles.caption,
                      ),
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

class _CallListTile extends StatelessWidget {
  final CallBooking booking;
  final VoidCallback onJoin;

  const _CallListTile({required this.booking, required this.onJoin});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final isToday = booking.startTime.day == now.day;
    final dayLabel = isToday ? 'TODAY' : booking.dayOfWeek;
    final dateNum = booking.startTime.day.toString();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: PQTheme.lightBorder),
        ),
        child: Row(
          children: [
            Column(
              children: [
                Text(dayLabel, style: AppTextStyles.overline),
                Text(
                  dateNum,
                  style: AppTextStyles.headlineMedium.copyWith(fontWeight: FontWeight.w700),
                ),
              ],
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(booking.subject, style: AppTextStyles.titleLarge, maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      const Icon(Icons.schedule, size: 12, color: PQTheme.vvMid),
                      const SizedBox(width: 4),
                      Text(booking.timeRangeFormatted, style: AppTextStyles.caption),
                    ],
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: onJoin,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: PQTheme.vvDeep,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Join',
                  style: AppTextStyles.labelLarge.copyWith(color: Colors.white, fontSize: 13),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
