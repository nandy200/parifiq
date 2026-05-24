import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/pq_bottom_nav.dart';

const _studentItems = [
  PQNavItem(
    icon: Icons.home_outlined,
    activeIcon: Icons.home,
    label: 'Home',
  ),
  PQNavItem(
    icon: Icons.play_circle_outline,
    activeIcon: Icons.play_circle,
    label: 'Browse',
  ),
  PQNavItem(
    icon: Icons.chat_bubble_outline,
    activeIcon: Icons.chat_bubble,
    label: 'Messages',
  ),
  PQNavItem(
    icon: Icons.video_library_outlined,
    activeIcon: Icons.video_library,
    label: 'Library',
  ),
  PQNavItem(
    icon: Icons.person_outline,
    activeIcon: Icons.person,
    label: 'Dashboard',
  ),
];

class StudentShellScreen extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const StudentShellScreen({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: PQBottomNav(
        currentIndex: navigationShell.currentIndex,
        onTap: (index) => navigationShell.goBranch(
          index,
          initialLocation: index == navigationShell.currentIndex,
        ),
        items: _studentItems,
      ),
    );
  }
}
