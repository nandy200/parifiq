import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/avatar_widget.dart';
import '../../../core/models/models.dart';
import '../providers/student_provider.dart';

class StudentPaymentsScreen extends ConsumerWidget {
  const StudentPaymentsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final upcomingCalls = ref.watch(upcomingCallsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('My Calls', style: AppTextStyles.headlineLarge),
                    Text('Upcoming & past sessions', style: AppTextStyles.bodySmall),
                  ],
                ),
              ),
            ),

            // Summary card
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Sessions This Month',
                                style: AppTextStyles.caption.copyWith(color: Colors.white70)),
                            const SizedBox(height: 4),
                            Text('4 Sessions',
                                style: AppTextStyles.headlineMedium.copyWith(color: Colors.white)),
                            const SizedBox(height: 4),
                            Text('\$240 spent',
                                style: AppTextStyles.bodySmall.copyWith(color: Colors.white60)),
                          ],
                        ),
                      ),
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.video_call, color: Colors.white, size: 28),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Upcoming calls
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
                child: Text('Upcoming Calls', style: AppTextStyles.headlineSmall),
              ),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, i) => _UpcomingCallCard(
                  booking: upcomingCalls[i],
                  onJoin: () => context.push('/video-call/${upcomingCalls[i].id}'),
                  onCancel: () {},
                ),
                childCount: upcomingCalls.length,
              ),
            ),

            // Past sessions
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
                child: Text('Past Sessions', style: AppTextStyles.headlineSmall),
              ),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, i) => _PastCallCard(
                  tutorName: ['Prof. James Smith', 'Elena Zhao', 'Marcus Thorne'][i % 3],
                  subject: ['Calculus II', 'Organic Chemistry', 'Linear Algebra'][i % 3],
                  date: '${['Apr 28', 'Apr 15', 'Apr 3'][i % 3]}, 2026',
                  duration: ['60 min', '45 min', '90 min'][i % 3],
                  amount: ['\$70', '\$65', '\$83'][i % 3],
                  onReview: () {},
                  onRebook: () {},
                ),
                childCount: 3,
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }
}

class _UpcomingCallCard extends StatelessWidget {
  final CallBooking booking;
  final VoidCallback onJoin;
  final VoidCallback onCancel;

  const _UpcomingCallCard({
    required this.booking,
    required this.onJoin,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.accentLight,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    children: [
                      Text(
                        booking.dayOfWeek,
                        style: AppTextStyles.overline.copyWith(color: AppColors.accent),
                      ),
                      Text(
                        '${booking.startTime.day}',
                        style: AppTextStyles.headlineMedium.copyWith(
                          color: AppColors.accent,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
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
                          const Icon(Icons.schedule, size: 12, color: AppColors.secondaryText),
                          const SizedBox(width: 4),
                          Text(booking.timeRangeFormatted, style: AppTextStyles.caption),
                        ],
                      ),
                    ],
                  ),
                ),
                Text(
                  '\$${booking.price.toInt()}',
                  style: AppTextStyles.headlineSmall.copyWith(fontWeight: FontWeight.w700),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: onCancel,
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.border),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Center(
                        child: Text('Cancel', style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.secondaryText,
                        )),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: GestureDetector(
                    onTap: onJoin,
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Center(
                        child: Text('Join Call', style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        )),
                      ),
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
}

class _PastCallCard extends StatelessWidget {
  final String tutorName;
  final String subject;
  final String date;
  final String duration;
  final String amount;
  final VoidCallback onReview;
  final VoidCallback onRebook;

  const _PastCallCard({
    required this.tutorName,
    required this.subject,
    required this.date,
    required this.duration,
    required this.amount,
    required this.onReview,
    required this.onRebook,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            AvatarWidget(name: tutorName, size: 44),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(subject, style: AppTextStyles.titleLarge, maxLines: 1, overflow: TextOverflow.ellipsis),
                  Text(tutorName, style: AppTextStyles.caption),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Text(date, style: AppTextStyles.caption),
                      const SizedBox(width: 8),
                      const Icon(Icons.circle, size: 4, color: AppColors.secondaryText),
                      const SizedBox(width: 8),
                      Text(duration, style: AppTextStyles.caption),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(amount, style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.successLight,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    'Completed',
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.success,
                      fontWeight: FontWeight.w600,
                      fontSize: 10,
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
}
