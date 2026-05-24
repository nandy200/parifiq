import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../../theme/parifiq_theme.dart';

enum AppButtonVariant { primary, secondary, outline, ghost, danger }

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final AppButtonVariant variant;
  final bool isLoading;
  final bool isFullWidth;
  final double height;
  final double borderRadius;
  final Widget? icon;
  final double? fontSize;

  final Color? backgroundColor;
  final Color? foregroundColor;

  const AppButton({
    super.key,
    required this.label,
    this.onTap,
    this.variant = AppButtonVariant.primary,
    this.isLoading = false,
    this.isFullWidth = true,
    this.height = 52,
    this.borderRadius = 26,
    this.icon,
    this.fontSize,
    this.backgroundColor,
    this.foregroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final colors = _resolveColors();
    final bg = backgroundColor ?? colors.$1;
    final fg = foregroundColor ?? colors.$2;
    return SizedBox(
      width: isFullWidth ? double.infinity : null,
      height: height,
      child: Material(
        color: bg,
        borderRadius: BorderRadius.circular(borderRadius),
        child: InkWell(
          onTap: isLoading ? null : onTap,
          borderRadius: BorderRadius.circular(borderRadius),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(borderRadius),
              border: variant == AppButtonVariant.outline
                  ? Border.all(color: PQTheme.lightBorder, width: 1.5)
                  : null,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: isFullWidth ? MainAxisSize.max : MainAxisSize.min,
              children: [
                if (isLoading)
                  SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: fg,
                    ),
                  )
                else ...[
                  if (icon != null) ...[
                    icon!,
                    const SizedBox(width: 8),
                  ],
                  Text(
                    label,
                    style: AppTextStyles.labelLarge.copyWith(
                      color: fg,
                      fontSize: fontSize ?? 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  (Color, Color) _resolveColors() {
    switch (variant) {
      case AppButtonVariant.primary:
        return (PQTheme.vvDeep, PQTheme.lightCard);
      case AppButtonVariant.secondary:
        return (AppColors.accentLight, AppColors.accent);
      case AppButtonVariant.outline:
        return (AppColors.surface, AppColors.primaryText);
      case AppButtonVariant.ghost:
        return (Colors.transparent, AppColors.primaryText);
      case AppButtonVariant.danger:
        return (AppColors.liveLight, AppColors.live);
    }
  }
}

class AppSmallButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final bool isDark;

  const AppSmallButton({
    super.key,
    required this.label,
    this.onTap,
    this.isDark = true,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isDark ? PQTheme.vvDeep : AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          border: isDark ? null : Border.all(color: PQTheme.lightBorder),
        ),
        child: Text(
          label,
          style: AppTextStyles.labelLarge.copyWith(
            color: isDark ? AppColors.surface : AppColors.primaryText,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}
