import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class LiveBadge extends StatelessWidget {
  final int? viewerCount;
  final bool mini;

  const LiveBadge({super.key, this.viewerCount, this.mini = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: mini ? 6 : 8,
        vertical: mini ? 2 : 3,
      ),
      decoration: BoxDecoration(
        color: AppColors.live,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '● LIVE',
            style: TextStyle(
              color: Colors.white,
              fontSize: mini ? 9 : 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
            ),
          ),
          if (viewerCount != null) ...[
            const SizedBox(width: 4),
            Text(
              _format(viewerCount!),
              style: TextStyle(
                color: Colors.white,
                fontSize: mini ? 9 : 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ],
      ),
    );
  }

  String _format(int count) {
    if (count >= 1000) return '${(count / 1000).toStringAsFixed(1)}k';
    return '$count';
  }
}

class ViewerCountBadge extends StatelessWidget {
  final int count;

  const ViewerCountBadge({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.black54,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.remove_red_eye_outlined, size: 12, color: Colors.white),
          const SizedBox(width: 4),
          Text(
            _format(count),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  String _format(int c) => c >= 1000 ? '${(c / 1000).toStringAsFixed(1)}k' : '$c';
}
