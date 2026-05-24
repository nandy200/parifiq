import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/parifiq_theme.dart';

// ─────────────────────────────────────────────────────────────────────────────
// 1. PQLiveBadge
// Red pill with animated pulsing dot + "LIVE" text. Optional viewer count.
// ─────────────────────────────────────────────────────────────────────────────

class PQLiveBadge extends StatefulWidget {
  final int? viewerCount;
  final bool mini;

  const PQLiveBadge({super.key, this.viewerCount, this.mini = false});

  @override
  State<PQLiveBadge> createState() => _PQLiveBadgeState();
}

class _PQLiveBadgeState extends State<PQLiveBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse;
  late final Animation<double> _opacity;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
    _opacity = Tween<double>(begin: 1.0, end: 0.25).animate(
      CurvedAnimation(parent: _pulse, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final fs = widget.mini ? 9.0 : 11.0;
    final ph = widget.mini ? 6.0 : 8.0;
    final pv = widget.mini ? 2.0 : 4.0;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: ph, vertical: pv),
      decoration: BoxDecoration(
        color: PQTheme.red,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          FadeTransition(
            opacity: _opacity,
            child: Container(
              width: widget.mini ? 5 : 6,
              height: widget.mini ? 5 : 6,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
            ),
          ),
          const SizedBox(width: 4),
          Text(
            'LIVE',
            style: GoogleFonts.spaceGrotesk(
              color: Colors.white,
              fontSize: fs,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
            ),
          ),
          if (widget.viewerCount != null) ...[
            const SizedBox(width: 5),
            Text(
              _formatCount(widget.viewerCount!),
              style: GoogleFonts.spaceGrotesk(
                color: Colors.white,
                fontSize: fs,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ],
      ),
    );
  }

  String _formatCount(int n) =>
      n >= 1000 ? '${(n / 1000).toStringAsFixed(1)}k' : '$n';
}

// ─────────────────────────────────────────────────────────────────────────────
// 2. PQViewerCount
// Semi-transparent dark pill with eye icon + count.
// ─────────────────────────────────────────────────────────────────────────────

class PQViewerCount extends StatelessWidget {
  final int count;

  const PQViewerCount({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.54),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.remove_red_eye_outlined,
              size: 12, color: Colors.white),
          const SizedBox(width: 4),
          Text(
            _format(count),
            style: GoogleFonts.spaceGrotesk(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  String _format(int n) =>
      n >= 1000 ? '${(n / 1000).toStringAsFixed(1)}k' : '$n';
}

// ─────────────────────────────────────────────────────────────────────────────
// 3. PQAvatarInitials
// Rounded-rect avatar (radius 12) with initials. Optional border.
// ─────────────────────────────────────────────────────────────────────────────

class PQAvatarInitials extends StatelessWidget {
  final String initials;
  final Color backgroundColor;
  final double size;
  final bool showBorder;
  final bool showOnlineDot;

  const PQAvatarInitials({
    super.key,
    required this.initials,
    required this.backgroundColor,
    this.size = 36,
    this.showBorder = false,
    this.showOnlineDot = false,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(12),
            border: showBorder
                ? Border.all(color: Colors.white, width: 2)
                : null,
          ),
          child: Center(
            child: Text(
              initials.toUpperCase(),
              style: GoogleFonts.spaceGrotesk(
                color: Colors.white,
                fontSize: size * 0.36,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
        if (showOnlineDot)
          Positioned(
            bottom: -2,
            right: -2,
            child: Container(
              width: size * 0.28,
              height: size * 0.28,
              decoration: BoxDecoration(
                color: PQTheme.green,
                shape: BoxShape.circle,
                border: Border.all(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  width: 1.5,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// 4. PQJoinButton
// Cyan pill button with cyan box shadow.
// ─────────────────────────────────────────────────────────────────────────────

class PQJoinButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final bool isLoading;

  const PQJoinButton({
    super.key,
    this.label = 'Join',
    this.onTap,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading ? null : onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: PQTheme.cyan,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: PQTheme.cyan.withValues(alpha: 0.35),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: isLoading
            ? const SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: PQTheme.darkBg,
                ),
              )
            : Text(
                label,
                style: GoogleFonts.spaceGrotesk(
                  color: PQTheme.darkBg,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// 5. PQPrimaryButton
// Full-width. Dark: vvPrimary bg. Light: navy bg. Both: white text.
// ─────────────────────────────────────────────────────────────────────────────

class PQPrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final bool isLoading;
  final double height;
  final Widget? leadingIcon;

  const PQPrimaryButton({
    super.key,
    required this.label,
    this.onTap,
    this.isLoading = false,
    this.height = 52,
    this.leadingIcon,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? PQTheme.vvPrimary : PQTheme.navy;

    return SizedBox(
      width: double.infinity,
      height: height,
      child: Material(
        color: bg,
        borderRadius: BorderRadius.circular(26),
        child: InkWell(
          onTap: isLoading ? null : onTap,
          borderRadius: BorderRadius.circular(26),
          child: Center(
            child: isLoading
                ? SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white.withValues(alpha: 0.85),
                    ),
                  )
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (leadingIcon != null) ...[
                        leadingIcon!,
                        const SizedBox(width: 8),
                      ],
                      Text(
                        label,
                        style: GoogleFonts.spaceGrotesk(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// 6. PQSecondaryButton
// Full-width, transparent bg. Dark: cyan border+text. Light: vvPrimary border+text.
// ─────────────────────────────────────────────────────────────────────────────

class PQSecondaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final bool isLoading;
  final double height;

  const PQSecondaryButton({
    super.key,
    required this.label,
    this.onTap,
    this.isLoading = false,
    this.height = 52,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = isDark ? PQTheme.cyan : PQTheme.vvPrimary;

    return SizedBox(
      width: double.infinity,
      height: height,
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(26),
        child: InkWell(
          onTap: isLoading ? null : onTap,
          borderRadius: BorderRadius.circular(26),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(26),
              border: Border.all(color: accent, width: 1.5),
            ),
            child: Center(
              child: isLoading
                  ? SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: accent),
                    )
                  : Text(
                      label,
                      style: GoogleFonts.spaceGrotesk(
                        color: accent,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// 7. PQSearchBar
// Rounded rect search input. Dark: vvInput bg. Light: white bg.
// ─────────────────────────────────────────────────────────────────────────────

class PQSearchBar extends StatelessWidget {
  final String placeholder;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final bool showFilterIcon;
  final VoidCallback? onFilterTap;

  const PQSearchBar({
    super.key,
    this.placeholder = 'Search...',
    this.controller,
    this.onChanged,
    this.showFilterIcon = false,
    this.onFilterTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg          = isDark ? PQTheme.vvInput   : PQTheme.lightCard;
    final borderColor = isDark ? PQTheme.vvMist    : PQTheme.vvPale;
    final iconColor   = isDark ? PQTheme.vvMid     : PQTheme.navyMid;
    final hintColor   = isDark ? PQTheme.vvMid     : PQTheme.navyMid;
    final textColor   = isDark ? PQTheme.vvSoft    : PQTheme.navy;

    return Container(
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor),
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: GoogleFonts.spaceGrotesk(color: textColor, fontSize: 14),
        decoration: InputDecoration(
          hintText: placeholder,
          hintStyle: GoogleFonts.spaceGrotesk(color: hintColor, fontSize: 14),
          prefixIcon: Icon(Icons.search_rounded, size: 20, color: iconColor),
          suffixIcon: showFilterIcon
              ? GestureDetector(
                  onTap: onFilterTap,
                  child: Icon(Icons.tune_rounded, size: 20, color: iconColor),
                )
              : null,
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 4, vertical: 14),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// 8. PQChip
// Selectable pill. Selected: vvPrimary fill + white text. Unselected: surface.
// ─────────────────────────────────────────────────────────────────────────────

class PQChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback? onTap;
  final IconData? icon;

  const PQChip({
    super.key,
    required this.label,
    this.isSelected = false,
    this.onTap,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final bg     = isSelected
        ? PQTheme.vvDeep
        : (isDark ? PQTheme.vvInput : PQTheme.lightSurface);
    final border = isSelected
        ? PQTheme.vvDeep
        : (isDark ? PQTheme.vvMist : PQTheme.vvPale);
    final fg     = isSelected
        ? Colors.white
        : (isDark ? PQTheme.vvSoft : PQTheme.navyMid);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 14, color: fg),
              const SizedBox(width: 6),
            ],
            Text(
              label,
              style: GoogleFonts.spaceGrotesk(
                color: fg,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// 9. PQSectionHeader
// Bold title left, optional cyan action link right.
// ─────────────────────────────────────────────────────────────────────────────

class PQSectionHeader extends StatelessWidget {
  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;
  final EdgeInsetsGeometry padding;

  const PQSectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
    this.padding = const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final titleColor  = isDark ? PQTheme.vvSoft : PQTheme.navy;
    const actionColor = PQTheme.vvDeep;

    return Padding(
      padding: padding,
      child: Row(
        children: [
          Text(
            title,
            style: GoogleFonts.spaceGrotesk(
              color: titleColor,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          const Spacer(),
          if (actionLabel != null)
            GestureDetector(
              onTap: onAction,
              child: Text(
                actionLabel!,
                style: GoogleFonts.spaceGrotesk(
                  color: actionColor,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// 10. PQCardDark
// darkCard bg, 16px radius, 1px border at white08, 12px padding.
// ─────────────────────────────────────────────────────────────────────────────

class PQCardDark extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  const PQCardDark({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(12),
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          color: PQTheme.darkCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: PQTheme.white08),
        ),
        child: child,
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// 11. PQCardLight
// White bg, 16px radius, 1px border at vvPale, 12px padding.
// ─────────────────────────────────────────────────────────────────────────────

class PQCardLight extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  const PQCardLight({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(12),
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          color: PQTheme.lightCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: PQTheme.vvPale),
        ),
        child: child,
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// 12. PQToggle
// Custom iOS-style toggle. On: vvPrimary track. Off: vvSoft track.
// ─────────────────────────────────────────────────────────────────────────────

class PQToggle extends StatefulWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;

  const PQToggle({super.key, required this.value, this.onChanged});

  @override
  State<PQToggle> createState() => _PQToggleState();
}

class _PQToggleState extends State<PQToggle>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _slide;
  late final Animation<Color?> _track;

  static const _w = 44.0;
  static const _h = 26.0;
  static const _thumb = 20.0;
  static const _travel = _w - _thumb - 6;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
      value: widget.value ? 1.0 : 0.0,
    );
    _slide = Tween<double>(begin: 0, end: _travel).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
    );
    _track = ColorTween(begin: PQTheme.vvSoft, end: PQTheme.vvPrimary)
        .animate(_ctrl);
  }

  @override
  void didUpdateWidget(PQToggle old) {
    super.didUpdateWidget(old);
    if (widget.value != old.value) {
      widget.value ? _ctrl.forward() : _ctrl.reverse();
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => widget.onChanged?.call(!widget.value),
      child: AnimatedBuilder(
        animation: _ctrl,
        builder: (context, _) {
          return Container(
            width: _w,
            height: _h,
            decoration: BoxDecoration(
              color: _track.value,
              borderRadius: BorderRadius.circular(_h / 2),
            ),
            child: Stack(
              children: [
                Positioned(
                  left: 3 + _slide.value,
                  top: (_h - _thumb) / 2,
                  child: Container(
                    width: _thumb,
                    height: _thumb,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// 13 & 14. PQBottomNavDark / PQBottomNavLight
// 4 nav items + 1 central FAB.  Backed by shared _PQBottomNavBase.
// ─────────────────────────────────────────────────────────────────────────────

class PQNavBarItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;

  const PQNavBarItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });
}

class PQBottomNavDark extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<PQNavBarItem> items;   // must have exactly 4 items
  final IconData fabIcon;
  final VoidCallback? onFabTap;
  final String? fabTooltip;

  const PQBottomNavDark({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.items,
    this.fabIcon = Icons.add,
    this.onFabTap,
    this.fabTooltip,
  }) : assert(items.length == 4, 'PQBottomNavDark requires exactly 4 items');

  @override
  Widget build(BuildContext context) {
    return _PQBottomNavBase(
      currentIndex: currentIndex,
      onTap: onTap,
      items: items,
      fabIcon: fabIcon,
      onFabTap: onFabTap,
      fabTooltip: fabTooltip,
      bg: PQTheme.darkCard,
      borderColor: PQTheme.white08,
      activeColor: PQTheme.cyan,
      inactiveColor: PQTheme.white30,
      fabBg: PQTheme.vvPrimary,
      fabFg: PQTheme.darkBg,
    );
  }
}

class PQBottomNavLight extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<PQNavBarItem> items;   // must have exactly 4 items
  final IconData fabIcon;
  final VoidCallback? onFabTap;
  final String? fabTooltip;

  const PQBottomNavLight({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.items,
    this.fabIcon = Icons.add,
    this.onFabTap,
    this.fabTooltip,
  }) : assert(items.length == 4, 'PQBottomNavLight requires exactly 4 items');

  @override
  Widget build(BuildContext context) {
    return _PQBottomNavBase(
      currentIndex: currentIndex,
      onTap: onTap,
      items: items,
      fabIcon: fabIcon,
      onFabTap: onFabTap,
      fabTooltip: fabTooltip,
      bg: PQTheme.lightCard,
      borderColor: PQTheme.lightBorder,
      activeColor: PQTheme.cyan,
      inactiveColor: PQTheme.vvMid,
      fabBg: PQTheme.vvPrimary,
      fabFg: PQTheme.lightCard,
    );
  }
}

class _PQBottomNavBase extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<PQNavBarItem> items;
  final IconData fabIcon;
  final VoidCallback? onFabTap;
  final String? fabTooltip;
  final Color bg;
  final Color borderColor;
  final Color activeColor;
  final Color inactiveColor;
  final Color fabBg;
  final Color fabFg;

  const _PQBottomNavBase({
    required this.currentIndex,
    required this.onTap,
    required this.items,
    required this.fabIcon,
    required this.onFabTap,
    required this.fabTooltip,
    required this.bg,
    required this.borderColor,
    required this.activeColor,
    required this.inactiveColor,
    required this.fabBg,
    required this.fabFg,
  });

  @override
  Widget build(BuildContext context) {
    // items[0..1] left of FAB, items[2..3] right of FAB
    // FAB sits at logical index 4 (separate onFabTap)
    return Container(
      decoration: BoxDecoration(
        color: bg,
        border: Border(top: BorderSide(color: borderColor, width: 1)),
      ),
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).padding.bottom,
      ),
      child: SizedBox(
        height: 60,
        child: Row(
          children: [
            // Left 2 items
            Expanded(
              child: Row(
                children: [
                  _NavItem(
                    item: items[0],
                    index: 0,
                    currentIndex: currentIndex,
                    onTap: onTap,
                    activeColor: activeColor,
                    inactiveColor: inactiveColor,
                  ),
                  _NavItem(
                    item: items[1],
                    index: 1,
                    currentIndex: currentIndex,
                    onTap: onTap,
                    activeColor: activeColor,
                    inactiveColor: inactiveColor,
                  ),
                ],
              ),
            ),

            // Central FAB slot
            Tooltip(
              message: fabTooltip ?? '',
              child: GestureDetector(
                onTap: onFabTap,
                child: Container(
                  width: 52,
                  height: 52,
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                    color: fabBg,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: fabBg.withValues(alpha: 0.4),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Icon(fabIcon, color: fabFg, size: 24),
                ),
              ),
            ),

            // Right 2 items
            Expanded(
              child: Row(
                children: [
                  _NavItem(
                    item: items[2],
                    index: 2,
                    currentIndex: currentIndex,
                    onTap: onTap,
                    activeColor: activeColor,
                    inactiveColor: inactiveColor,
                  ),
                  _NavItem(
                    item: items[3],
                    index: 3,
                    currentIndex: currentIndex,
                    onTap: onTap,
                    activeColor: activeColor,
                    inactiveColor: inactiveColor,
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

class _NavItem extends StatelessWidget {
  final PQNavBarItem item;
  final int index;
  final int currentIndex;
  final ValueChanged<int> onTap;
  final Color activeColor;
  final Color inactiveColor;

  const _NavItem({
    required this.item,
    required this.index,
    required this.currentIndex,
    required this.onTap,
    required this.activeColor,
    required this.inactiveColor,
  });

  @override
  Widget build(BuildContext context) {
    final isActive = index == currentIndex;
    final color = isActive ? activeColor : inactiveColor;

    return Expanded(
      child: GestureDetector(
        onTap: () => onTap(index),
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isActive ? item.activeIcon : item.icon,
              color: color,
              size: 22,
            ),
            const SizedBox(height: 3),
            Text(
              item.label,
              style: GoogleFonts.spaceGrotesk(
                color: color,
                fontSize: 10,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// 15. PQTutorCard
// Horizontal scroll card: avatar initials, name, subject, amber star rating.
// ─────────────────────────────────────────────────────────────────────────────

class PQTutorCard extends StatelessWidget {
  final String name;
  final String subject;
  final double rating;
  final Color avatarColor;
  final bool isLive;
  final int? viewerCount;
  final VoidCallback? onTap;
  final double width;

  const PQTutorCard({
    super.key,
    required this.name,
    required this.subject,
    required this.rating,
    required this.avatarColor,
    this.isLive = false,
    this.viewerCount,
    this.onTap,
    this.width = 160,
  });

  String get _initials {
    final parts = name.trim().split(' ');
    return parts.length >= 2
        ? '${parts[0][0]}${parts[1][0]}'.toUpperCase()
        : (name.isNotEmpty ? name[0].toUpperCase() : '?');
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardBg    = isDark ? PQTheme.darkCard    : PQTheme.lightCard;
    final borderClr = isDark ? PQTheme.vvMist      : PQTheme.vvPale;
    final nameClr   = isDark ? PQTheme.vvSoft      : PQTheme.navy;
    final subClr    = isDark ? PQTheme.vvMid       : PQTheme.navyMid;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: borderClr),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Thumbnail header
            Stack(
              children: [
                Container(
                  height: 90,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(15)),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        avatarColor,
                        avatarColor.withValues(alpha: 0.55),
                      ],
                    ),
                  ),
                  child: Center(
                    child: PQAvatarInitials(
                      initials: _initials,
                      backgroundColor: Colors.white.withValues(alpha: 0.2),
                      size: 40,
                      showBorder: true,
                    ),
                  ),
                ),
                if (isLive)
                  const Positioned(
                    top: 8,
                    left: 8,
                    child: PQLiveBadge(mini: true),
                  ),
                if (isLive && viewerCount != null)
                  Positioned(
                    bottom: 8,
                    left: 8,
                    child: PQViewerCount(count: viewerCount!),
                  ),
              ],
            ),
            // Info
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: GoogleFonts.spaceGrotesk(
                      color: nameClr,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subject,
                    style: GoogleFonts.spaceGrotesk(
                      color: subClr,
                      fontSize: 11,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.star_rounded,
                          size: 12, color: PQTheme.amber),
                      const SizedBox(width: 3),
                      Text(
                        rating.toStringAsFixed(1),
                        style: GoogleFonts.spaceGrotesk(
                          color: subClr,
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                        ),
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

// ─────────────────────────────────────────────────────────────────────────────
// 16. PQLiveSessionCard
// Card with coloured thumbnail, LIVE badge overlay, viewer count, title, tutor.
// ─────────────────────────────────────────────────────────────────────────────

class PQLiveSessionCard extends StatelessWidget {
  final String title;
  final String tutorName;
  final int viewerCount;
  final Color thumbnailColor;
  final String? thumbnailEmoji;
  final VoidCallback? onTap;
  final double width;

  const PQLiveSessionCard({
    super.key,
    required this.title,
    required this.tutorName,
    required this.viewerCount,
    required this.thumbnailColor,
    this.thumbnailEmoji,
    this.onTap,
    this.width = 220,
  });

  String get _initials {
    final parts = tutorName.trim().split(' ');
    return parts.length >= 2
        ? '${parts[0][0]}${parts[1][0]}'.toUpperCase()
        : (tutorName.isNotEmpty ? tutorName[0].toUpperCase() : '?');
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardBg    = isDark ? PQTheme.darkCard : PQTheme.lightCard;
    final borderClr = isDark ? PQTheme.vvMist   : PQTheme.vvPale;
    final nameClr   = isDark ? PQTheme.vvSoft   : PQTheme.navy;
    final subClr    = isDark ? PQTheme.vvMid    : PQTheme.navyMid;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: borderClr),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Thumbnail
              Stack(
                children: [
                  Container(
                    height: 130,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          thumbnailColor,
                          PQTheme.darkBg,
                        ],
                      ),
                    ),
                    child: thumbnailEmoji != null
                        ? Center(
                            child: Text(
                              thumbnailEmoji!,
                              style: const TextStyle(fontSize: 40),
                            ),
                          )
                        : null,
                  ),
                  // LIVE badge top-left
                  const Positioned(
                    top: 10,
                    left: 10,
                    child: PQLiveBadge(mini: true),
                  ),
                  // Viewer count bottom-left
                  Positioned(
                    bottom: 10,
                    left: 10,
                    child: PQViewerCount(count: viewerCount),
                  ),
                ],
              ),
              // Info row
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        PQAvatarInitials(
                          initials: _initials,
                          backgroundColor: thumbnailColor,
                          size: 22,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            tutorName,
                            style: GoogleFonts.spaceGrotesk(
                              color: subClr,
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text(
                      title,
                      style: GoogleFonts.spaceGrotesk(
                        color: nameClr,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
