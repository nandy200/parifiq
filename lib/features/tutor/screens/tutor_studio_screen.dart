import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/avatar_widget.dart';
import '../../../core/models/models.dart';
import '../providers/tutor_provider.dart';
import '../../auth/providers/auth_provider.dart';
import '../../../theme/parifiq_theme.dart';

class TutorStudioScreen extends ConsumerWidget {
  const TutorStudioScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).user;
    final isLive = ref.watch(isTutorLiveProvider);
    final earnings = ref.watch(tutorEarningsProvider);
    final lessons = ref.watch(tutorLessonsProvider);

    return Scaffold(
      backgroundColor: PQTheme.lightBg,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _buildHeader(context, user, isLive)),
            if (isLive)
              SliverToBoxAdapter(child: _buildLobbyBanner(context, ref))
            else
              SliverToBoxAdapter(child: _buildGoLiveBanner(context)),
            SliverToBoxAdapter(child: _buildStartStreamCard(context, ref, isLive)),
            SliverToBoxAdapter(child: _buildPerformance(context, earnings)),
            SliverToBoxAdapter(child: _buildUpcomingLessons(context, lessons, ref)),
            SliverToBoxAdapter(child: _buildResourcesButton(context)),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, UserModel? user, bool isLive) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Tutor Studio', style: AppTextStyles.headlineLarge),
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: isLive ? AppColors.live : PQTheme.red,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      isLive ? 'LIVE' : 'OFFLINE',
                      style: AppTextStyles.overline.copyWith(
                        color: isLive ? AppColors.live : PQTheme.red,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          AvatarWidget(name: user?.name ?? 'Tutor', size: 40),
        ],
      ),
    );
  }

  Widget _buildLobbyBanner(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: PQTheme.vvPale,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: PQTheme.vvSoft),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Lobby Active', style: AppTextStyles.titleLarge),
                  Text('12 students waiting for you', style: AppTextStyles.caption),
                ],
              ),
            ),
            GestureDetector(
              onTap: () => context.push('/live-broadcasting'),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.live,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'LIVE',
                  style: AppTextStyles.labelLarge.copyWith(color: Colors.white, letterSpacing: 1),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGoLiveBanner(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: PQTheme.vvPale,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: PQTheme.vvSoft),
        ),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: const BoxDecoration(
                color: AppColors.background,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.cast, size: 26, color: AppColors.secondaryText),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Ready to teach?', style: AppTextStyles.headlineSmall),
                  Text('Broadcast your knowledge to the world.', style: AppTextStyles.caption),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStartStreamCard(BuildContext context, WidgetRef ref, bool isLive) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: GestureDetector(
        onTap: () {
          if (isLive) {
            context.push('/live-broadcasting');
          } else {
            context.push('/go-live');
          }
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: PQTheme.vvDeep,
            borderRadius: BorderRadius.circular(26),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.cast, color: Colors.white, size: 18),
              const SizedBox(width: 8),
              Text(
                isLive ? 'Return to Stream' : 'Start Live Stream',
                style: AppTextStyles.labelLarge.copyWith(color: Colors.white, fontSize: 15),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPerformance(BuildContext context, EarningsData earnings) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('Performance', style: AppTextStyles.headlineSmall),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: PQTheme.amberBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  'LAST 30 DAYS',
                  style: AppTextStyles.overline.copyWith(color: PQTheme.amber),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _MetricCard(
                  label: 'EARNINGS',
                  value: '\$${earnings.totalEarnings.toStringAsFixed(0)}',
                  change: '+12.5%',
                  isPositive: true,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _MetricCard(
                  label: 'SUBSCRIBERS',
                  value: '${earnings.activeSubscribers}',
                  change: '+8%',
                  isPositive: true,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            height: 140,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: PQTheme.lightBorder),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Revenue Growth', style: AppTextStyles.labelMedium),
                const SizedBox(height: 8),
                Expanded(child: _RevenueChart(data: earnings.weeklyRevenue)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUpcomingLessons(BuildContext context, List<LessonModel> lessons, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('Upcoming Lessons', style: AppTextStyles.headlineSmall),
              const Spacer(),
              GestureDetector(
                onTap: () {},
                child: Row(
                  children: [
                    const Icon(Icons.add, size: 16, color: PQTheme.vvDeep),
                    const SizedBox(width: 4),
                    Text('Add New', style: AppTextStyles.labelMedium.copyWith(color: PQTheme.vvDeep)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...lessons.map((lesson) => _LessonListItem(lesson: lesson)),
        ],
      ),
    );
  }

  Widget _buildResourcesButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: GestureDetector(
        onTap: () {},
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: PQTheme.lightBorder),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.folder_outlined, size: 20, color: AppColors.secondaryText),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Lesson Resources', style: AppTextStyles.titleLarge),
                    Text('12 PDFs, 4 Question Sets', style: AppTextStyles.caption),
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

class _MetricCard extends StatelessWidget {
  final String label;
  final String value;
  final String change;
  final bool isPositive;

  const _MetricCard({
    required this.label,
    required this.value,
    required this.change,
    required this.isPositive,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: PQTheme.lightBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppTextStyles.overline),
          const SizedBox(height: 6),
          Text(value, style: AppTextStyles.headlineMedium.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          Row(
            children: [
              Icon(
                isPositive ? Icons.arrow_upward : Icons.arrow_downward,
                size: 12,
                color: isPositive ? AppColors.success : AppColors.error,
              ),
              const SizedBox(width: 2),
              Text(
                change,
                style: AppTextStyles.caption.copyWith(
                  color: isPositive ? AppColors.success : AppColors.error,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RevenueChart extends StatelessWidget {
  final List<double> data;

  const _RevenueChart({required this.data});

  @override
  Widget build(BuildContext context) {
    const days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    final maxVal = data.reduce((a, b) => a > b ? a : b);

    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        maxY: maxVal + 1,
        barTouchData: BarTouchData(enabled: false),
        titlesData: FlTitlesData(
          show: true,
          leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 18,
              getTitlesWidget: (value, meta) {
                final i = value.toInt();
                if (i < 0 || i >= days.length) return const SizedBox.shrink();
                return Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    days[i],
                    style: AppTextStyles.caption.copyWith(fontSize: 10, color: PQTheme.vvMid),
                  ),
                );
              },
            ),
          ),
        ),
        gridData: const FlGridData(show: false),
        borderData: FlBorderData(show: false),
        barGroups: data.asMap().entries.map((e) {
          final isHighest = e.value == maxVal;
          return BarChartGroupData(
            x: e.key,
            barRods: [
              BarChartRodData(
                toY: e.value,
                color: isHighest ? PQTheme.vvPrimary : PQTheme.vvMist,
                width: 14,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(4),
                  topRight: Radius.circular(4),
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}

class _LessonListItem extends StatelessWidget {
  final LessonModel lesson;

  const _LessonListItem({required this.lesson});

  static final _colors = [AppColors.accent, AppColors.success, AppColors.warning];
  static int _colorIndex = 0;

  @override
  Widget build(BuildContext context) {
    final color = _colors[_colorIndex++ % _colors.length];
    final isToday = lesson.scheduledAt != null &&
        lesson.scheduledAt!.day == DateTime.now().day;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: PQTheme.lightBorder),
        ),
        child: Row(
          children: [
            Container(
              width: 4,
              height: 40,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    lesson.title,
                    style: AppTextStyles.titleLarge,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    isToday
                        ? 'Today · ${lesson.viewerCount} Students'
                        : 'Tomorrow · ${lesson.viewerCount} Students',
                    style: AppTextStyles.caption,
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: () {},
              child: Text(
                'Edit',
                style: AppTextStyles.labelMedium.copyWith(
                  color: PQTheme.vvDeep,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
