import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/avatar_widget.dart';
import '../../../core/widgets/live_badge.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/models/models.dart';
import '../providers/student_provider.dart';
import '../../../theme/parifiq_theme.dart';

class TutorProfileScreen extends ConsumerStatefulWidget {
  final String tutorId;

  const TutorProfileScreen({super.key, required this.tutorId});

  @override
  ConsumerState<TutorProfileScreen> createState() => _TutorProfileScreenState();
}

class _TutorProfileScreenState extends ConsumerState<TutorProfileScreen> {
  int _selectedDay = 1;
  String? _selectedSlot;

  @override
  Widget build(BuildContext context) {
    final tutor = ref.watch(tutorByIdProvider(widget.tutorId));

    if (tutor == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Tutor not found')),
      );
    }

    return Scaffold(
      backgroundColor: PQTheme.lightBg,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            backgroundColor: PQTheme.lightCard,
            leading: Padding(
              padding: const EdgeInsets.all(8),
              child: CircleAvatar(
                backgroundColor: Colors.white,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new, size: 16, color: AppColors.primaryText),
                  onPressed: () => context.pop(),
                ),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColors.avatarColorFor(tutor.name).withOpacity(0.3),
                      AppColors.surface,
                    ],
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(child: _buildProfileHeader(tutor)),
          SliverToBoxAdapter(child: _buildStats(tutor)),
          SliverToBoxAdapter(child: _buildBio(tutor)),
          SliverToBoxAdapter(child: _buildBooking(tutor)),
          SliverToBoxAdapter(child: _buildRecentStreams()),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }

  Widget _buildProfileHeader(TutorModel tutor) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
      child: Transform.translate(
        offset: const Offset(0, -20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                AvatarWidget(name: tutor.name, size: 56, showBorder: true),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(tutor.name, style: AppTextStyles.headlineMedium),
                          if (tutor.isVerified) ...[
                            const SizedBox(width: 4),
                            const Icon(Icons.verified, size: 18, color: PQTheme.vvPrimary),
                          ],
                        ],
                      ),
                      Text(tutor.subject, style: AppTextStyles.bodySmall),
                    ],
                  ),
                ),
                if (tutor.isLive)
                  GestureDetector(
                    onTap: () => context.push('/live-lesson/${tutor.id}'),
                    child: LiveBadge(viewerCount: tutor.viewerCount),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStats(TutorModel tutor) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: PQTheme.lightBorder),
        ),
        child: Row(
          children: [
            Expanded(child: _ProfileStat(value: tutor.followersFormatted, label: 'Followers')),
            _VerticalDivider(),
            Expanded(child: _ProfileStat(value: '${tutor.hoursLive}+', label: 'Hours Live')),
            _VerticalDivider(),
            Expanded(child: _ProfileStat(
              value: '${tutor.rating}',
              label: 'Rating',
              icon: const Icon(Icons.star, color: AppColors.warning, size: 14),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildBio(TutorModel tutor) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('BIOGRAPHY', style: AppTextStyles.overline),
          const SizedBox(height: 10),
          Text(tutor.bio, style: AppTextStyles.bodyMedium.copyWith(height: 1.6)),
        ],
      ),
    );
  }

  Widget _buildBooking(TutorModel tutor) {
    final now = DateTime.now();
    final days = List.generate(5, (i) => now.add(Duration(days: i)));

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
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
                Text('BOOK 1-ON-1', style: AppTextStyles.overline),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: PQTheme.amberBg,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '\$${tutor.hourlyRate.toInt()}/hr',
                    style: AppTextStyles.labelLarge.copyWith(color: PQTheme.amber),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Day selector
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: days.asMap().entries.map((entry) {
                final i = entry.key;
                final day = entry.value;
                const dayNames = ['MON', 'TUE', 'WED', 'THU', 'FRI'];
                final isSelected = _selectedDay == i;
                return GestureDetector(
                  onTap: () => setState(() {
                    _selectedDay = i;
                    _selectedSlot = null;
                  }),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    decoration: BoxDecoration(
                      color: isSelected ? PQTheme.vvDeep : Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        Text(
                          dayNames[i % dayNames.length],
                          style: AppTextStyles.caption.copyWith(
                            color: isSelected ? Colors.white70 : PQTheme.vvMid,
                            fontSize: 10,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${day.day}',
                          style: AppTextStyles.titleLarge.copyWith(
                            color: isSelected ? Colors.white : AppColors.primaryText,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),

            Text(
              'Available Slots (EST)',
              style: AppTextStyles.caption,
            ),
            const SizedBox(height: 10),

            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              childAspectRatio: 3.2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              children: tutor.availableSlots.map((slot) {
                final isSelected = _selectedSlot == slot;
                return GestureDetector(
                  onTap: () => setState(() => _selectedSlot = slot),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    decoration: BoxDecoration(
                      color: isSelected ? PQTheme.vvPale : AppColors.background,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: isSelected ? PQTheme.vvPrimary : PQTheme.vvSoft,
                        width: isSelected ? 1.5 : 1,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (isSelected) ...[
                          const Icon(Icons.check, size: 14, color: PQTheme.vvPrimary),
                          const SizedBox(width: 4),
                        ],
                        Text(
                          slot,
                          style: AppTextStyles.labelMedium.copyWith(
                            color: isSelected ? PQTheme.vvPrimary : AppColors.primaryText,
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),

            AppButton(
              label: 'Schedule Call',
              backgroundColor: PQTheme.vvDeep,
              onTap: _selectedSlot != null
                  ? () => ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Call scheduled for $_selectedSlot!'),
                          backgroundColor: AppColors.success,
                        ),
                      )
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentStreams() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('RECENT STREAMS', style: AppTextStyles.overline),
              const Spacer(),
              Text(
                'View All',
                style: AppTextStyles.labelMedium.copyWith(color: PQTheme.vvDeep),
              ),
            ],
          ),
          const SizedBox(height: 12),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.4,
            children: [
              _RecentStreamCard(title: 'Quantum Tunneling', views: '2.1k', duration: '1:24:05'),
              _RecentStreamCard(title: 'Calculus III', views: '1.6k', duration: '58:12'),
            ],
          ),
        ],
      ),
    );
  }
}

class _ProfileStat extends StatelessWidget {
  final String value;
  final String label;
  final Widget? icon;

  const _ProfileStat({required this.value, required this.label, this.icon});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[icon!, const SizedBox(width: 3)],
            Text(value, style: AppTextStyles.headlineMedium.copyWith(fontWeight: FontWeight.w700)),
          ],
        ),
        const SizedBox(height: 2),
        Text(label, style: AppTextStyles.caption),
      ],
    );
  }
}

class _VerticalDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 40, color: PQTheme.lightBorder);
  }
}

class _RecentStreamCard extends StatelessWidget {
  final String title;
  final String views;
  final String duration;

  const _RecentStreamCard({required this.title, required this.views, required this.duration});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.secondaryText.withOpacity(0.4), AppColors.primaryText],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            bottom: 6,
            right: 6,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(duration, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w600)),
            ),
          ),
          Positioned(
            bottom: 8,
            left: 8,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Row(
                  children: [
                    const Icon(Icons.remove_red_eye_outlined, size: 10, color: Colors.white70),
                    const SizedBox(width: 3),
                    Text(views, style: const TextStyle(color: Colors.white70, fontSize: 10)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
