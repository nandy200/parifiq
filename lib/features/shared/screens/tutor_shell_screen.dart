import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/pq_bottom_nav.dart';

const _tutorItems = [
  PQNavItem(
    icon: Icons.dashboard_outlined,
    activeIcon: Icons.dashboard,
    label: 'Studio',
  ),
  PQNavItem(
    icon: Icons.bar_chart_outlined,
    activeIcon: Icons.bar_chart,
    label: 'Analytics',
  ),
  PQNavItem(
    icon: Icons.account_balance_wallet_outlined,
    activeIcon: Icons.account_balance_wallet,
    label: 'Wallet',
  ),
];

class TutorShellScreen extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const TutorShellScreen({super.key, required this.navigationShell});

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
        items: _tutorItems,
      ),
    );
  }
}
