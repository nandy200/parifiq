import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/parifiq_theme.dart';

class PQNavItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;

  const PQNavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });
}

class PQBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<PQNavItem> items;

  const PQBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg             = isDark ? PQTheme.darkCard    : PQTheme.lightCard;
    final borderColor    = isDark ? PQTheme.white08     : PQTheme.lightBorder;
    const selectedColor  = PQTheme.cyan;
    final unselectedColor= isDark ? PQTheme.white30     : PQTheme.vvMid;

    return Container(
      decoration: BoxDecoration(
        color: bg,
        border: Border(top: BorderSide(color: borderColor, width: 1)),
      ),
      child: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: onTap,
        backgroundColor: bg,
        selectedItemColor: selectedColor,
        unselectedItemColor: unselectedColor,
        elevation: 0,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle: GoogleFonts.spaceGrotesk(
          fontSize: 11, fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: GoogleFonts.spaceGrotesk(
          fontSize: 11, fontWeight: FontWeight.w400,
        ),
        items: items
            .map((item) => BottomNavigationBarItem(
                  icon: Icon(item.icon),
                  activeIcon: Icon(item.activeIcon),
                  label: item.label,
                ))
            .toList(),
      ),
    );
  }
}
