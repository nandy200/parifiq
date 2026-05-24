import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

/// Parifiq design-system token registry + Material 3 theme.
///
/// Usage:
///   MaterialApp(theme: PQTheme.lightTheme, darkTheme: PQTheme.darkTheme)
///   Container(color: PQTheme.vvPrimary)
class PQTheme {
  PQTheme._();

  // ─────────────────────────────────────────────────────────────────────────
  // VESPER VIOLET RAMP  (Sherwin-Williams SW 6542 digital ramp)
  // ─────────────────────────────────────────────────────────────────────────

  /// Darkest background — near-black indigo
  static const Color vvDeepest = Color(0xFF0C0D14);

  /// Card background
  static const Color vvCard = Color(0xFF13141F);

  /// Elevated surface
  static const Color vvSurface = Color(0xFF1B1D2C);

  /// Input / chip background
  static const Color vvInput = Color(0xFF22253A);

  /// Deep violet — replaces all black buttons/selected states
  static const Color vvDeep = Color(0xFF4A5270);

  /// Rich violet — hover/pressed state
  static const Color vvRich = Color(0xFF5C6585);

  /// Primary brand — buttons, active states, FAB
  static const Color vvPrimary = Color(0xFF7B84A3);

  /// True SW 6542 — muted text, secondary labels
  static const Color vvMid = Color(0xFF99A0B2);

  /// Secondary text on light surfaces
  static const Color vvSoft = Color(0xFFC4C9D8);

  /// Light fills, pale tints
  static const Color vvPale = Color(0xFFE8EAF1);

  /// Transparent fill — 14% opacity
  static const Color vvMist = Color(0x2499A0B2);

  /// Ambient glow — 25% opacity
  static const Color vvGlow = Color(0x4099A0B2);

  // ─────────────────────────────────────────────────────────────────────────
  // SUPPORTING COLOURS
  // ─────────────────────────────────────────────────────────────────────────

  static const Color cyan      = Color(0xFF06B6D4);
  static const Color cyanBg    = Color(0x2406B6D4);
  static const Color cyanLight = Color(0x2406B6D4);
  static const Color cyanMist  = Color(0x1206B6D4);

  static const Color amber      = Color(0xFFF59E0B);
  static const Color amberBg    = Color(0x24F59E0B);
  static const Color amberLight = Color(0x24F59E0B);

  static const Color green      = Color(0xFF22C55E);
  static const Color greenBg    = Color(0x2122C55E);
  static const Color greenLight = Color(0x2122C55E);

  static const Color red      = Color(0xFFEF4444);
  static const Color redBg    = Color(0x21EF4444);
  static const Color redLight = Color(0x21EF4444);

  // ─────────────────────────────────────────────────────────────────────────
  // DARK SURFACE SCALE
  // ─────────────────────────────────────────────────────────────────────────

  static const Color darkBg       = Color(0xFF0C0D14);
  static const Color darkCard     = Color(0xFF13141F);
  static const Color darkSurface  = Color(0xFF1B1D2C);
  static const Color darkElevated = Color(0xFF22253A);

  // ─────────────────────────────────────────────────────────────────────────
  // LIGHT SURFACE SCALE
  // ─────────────────────────────────────────────────────────────────────────

  static const Color lightBg      = Color(0xFFF4F5FB);
  static const Color lightCard    = Color(0xFFFFFFFF);
  static const Color lightBorder  = Color(0xFFE2E5F0);
  static const Color lightSurface = Color(0xFFECEEF7);
  static const Color navy         = Color(0xFF0F1225);
  static const Color navyMid      = Color(0xFF3D4265);

  // ─────────────────────────────────────────────────────────────────────────
  // OPACITY WHITES  (for dark screens — computed at runtime)
  // ─────────────────────────────────────────────────────────────────────────

  static const Color white88 = Color(0xE0FFFFFF);
  static const Color white60 = Color(0x99FFFFFF);
  static const Color white30 = Color(0x4DFFFFFF);
  static const Color white08 = Color(0x14FFFFFF);

  // ─────────────────────────────────────────────────────────────────────────
  // TYPOGRAPHY  (Space Grotesk via Google Fonts)
  // ─────────────────────────────────────────────────────────────────────────

  static TextTheme _buildTextTheme(Color primary, Color secondary) {
    return TextTheme(
      displayLarge: GoogleFonts.spaceGrotesk(
        fontSize: 57, fontWeight: FontWeight.w700,
        color: primary, letterSpacing: -0.25,
      ),
      displayMedium: GoogleFonts.spaceGrotesk(
        fontSize: 45, fontWeight: FontWeight.w700,
        color: primary, letterSpacing: -0.25,
      ),
      displaySmall: GoogleFonts.spaceGrotesk(
        fontSize: 36, fontWeight: FontWeight.w600,
        color: primary,
      ),
      headlineLarge: GoogleFonts.spaceGrotesk(
        fontSize: 32, fontWeight: FontWeight.w700,
        color: primary, letterSpacing: -0.5,
      ),
      headlineMedium: GoogleFonts.spaceGrotesk(
        fontSize: 28, fontWeight: FontWeight.w700,
        color: primary, letterSpacing: -0.3,
      ),
      headlineSmall: GoogleFonts.spaceGrotesk(
        fontSize: 24, fontWeight: FontWeight.w600,
        color: primary,
      ),
      titleLarge: GoogleFonts.spaceGrotesk(
        fontSize: 22, fontWeight: FontWeight.w600,
        color: primary, letterSpacing: -0.2,
      ),
      titleMedium: GoogleFonts.spaceGrotesk(
        fontSize: 16, fontWeight: FontWeight.w600,
        color: primary, letterSpacing: 0.15,
      ),
      titleSmall: GoogleFonts.spaceGrotesk(
        fontSize: 14, fontWeight: FontWeight.w600,
        color: primary, letterSpacing: 0.1,
      ),
      bodyLarge: GoogleFonts.spaceGrotesk(
        fontSize: 16, fontWeight: FontWeight.w400,
        color: primary,
      ),
      bodyMedium: GoogleFonts.spaceGrotesk(
        fontSize: 14, fontWeight: FontWeight.w400,
        color: primary,
      ),
      bodySmall: GoogleFonts.spaceGrotesk(
        fontSize: 12, fontWeight: FontWeight.w400,
        color: secondary,
      ),
      labelLarge: GoogleFonts.spaceGrotesk(
        fontSize: 14, fontWeight: FontWeight.w600,
        color: primary, letterSpacing: 0.1,
      ),
      labelMedium: GoogleFonts.spaceGrotesk(
        fontSize: 12, fontWeight: FontWeight.w500,
        color: secondary, letterSpacing: 0.5,
      ),
      labelSmall: GoogleFonts.spaceGrotesk(
        fontSize: 11, fontWeight: FontWeight.w500,
        color: secondary, letterSpacing: 0.5,
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────────────────
  // DARK THEME
  // ─────────────────────────────────────────────────────────────────────────

  static ThemeData get darkTheme {
    const scheme = ColorScheme(
      brightness: Brightness.dark,

      // Primary — Vesper Violet
      primary:          vvPrimary,
      onPrimary:        darkBg,
      primaryContainer: vvInput,
      onPrimaryContainer: vvSoft,

      // Secondary — cyan accent
      secondary:          cyan,
      onSecondary:        darkBg,
      secondaryContainer: cyanLight,
      onSecondaryContainer: cyan,

      // Tertiary — amber
      tertiary:          amber,
      onTertiary:        darkBg,
      tertiaryContainer: amberLight,
      onTertiaryContainer: amber,

      // Error
      error:          red,
      onError:        darkBg,
      errorContainer: redLight,
      onErrorContainer: red,

      // Surfaces
      surface:          darkCard,
      onSurface:        vvSoft,
      surfaceContainerHighest: darkElevated,
      surfaceContainerHigh:    darkSurface,
      surfaceContainer:        darkCard,
      surfaceContainerLow:     darkCard,
      surfaceContainerLowest:  darkBg,

      // Outline
      outline:        vvMid,
      outlineVariant: vvMist,

      // Inverse
      inverseSurface:   vvPale,
      onInverseSurface: navy,
      inversePrimary:   navyMid,

      // Scrim & shadow
      scrim:  Color(0xCC0C0D14),
      shadow: Color(0xFF000000),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: darkBg,
      textTheme: _buildTextTheme(vvSoft, vvMid),
      primaryTextTheme: _buildTextTheme(vvSoft, vvMid),

      appBarTheme: AppBarTheme(
        backgroundColor: darkBg,
        foregroundColor: vvSoft,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
        ),
        titleTextStyle: GoogleFonts.spaceGrotesk(
          fontSize: 18, fontWeight: FontWeight.w600,
          color: vvSoft,
        ),
        iconTheme: const IconThemeData(color: vvSoft, size: 22),
      ),

      cardTheme: CardThemeData(
        color: darkCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: vvMist, width: 1),
        ),
        margin: EdgeInsets.zero,
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: vvInput,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: vvMist),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: vvMist),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: vvPrimary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: red, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        hintStyle: GoogleFonts.spaceGrotesk(color: vvMid, fontSize: 14),
        prefixIconColor: vvMid,
        suffixIconColor: vvMid,
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: vvPrimary,
          foregroundColor: darkBg,
          minimumSize: const Size(double.infinity, 52),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
          elevation: 0,
          textStyle: GoogleFonts.spaceGrotesk(
            fontSize: 15, fontWeight: FontWeight.w600,
          ),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: vvSoft,
          minimumSize: const Size(double.infinity, 52),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
          side: const BorderSide(color: vvMist, width: 1.5),
          textStyle: GoogleFonts.spaceGrotesk(
            fontSize: 15, fontWeight: FontWeight.w600,
          ),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: vvPrimary,
          textStyle: GoogleFonts.spaceGrotesk(
            fontSize: 14, fontWeight: FontWeight.w600,
          ),
        ),
      ),

      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: vvPrimary,
        foregroundColor: darkBg,
        elevation: 0,
        shape: CircleBorder(),
      ),

      chipTheme: ChipThemeData(
        backgroundColor: vvInput,
        selectedColor: vvPrimary,
        disabledColor: vvMist,
        labelStyle: GoogleFonts.spaceGrotesk(
          fontSize: 12, fontWeight: FontWeight.w500, color: vvSoft,
        ),
        secondaryLabelStyle: GoogleFonts.spaceGrotesk(
          fontSize: 12, fontWeight: FontWeight.w500, color: darkBg,
        ),
        side: const BorderSide(color: vvMist),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      ),

      dividerTheme: const DividerThemeData(
        color: vvMist,
        thickness: 1,
        space: 1,
      ),

      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return darkBg;
          return vvMid;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return vvPrimary;
          return vvInput;
        }),
        trackOutlineColor: WidgetStateProperty.all(vvMist),
      ),

      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: darkCard,
        selectedItemColor: vvPrimary,
        unselectedItemColor: vvMid,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        selectedLabelStyle: GoogleFonts.spaceGrotesk(
          fontSize: 11, fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: GoogleFonts.spaceGrotesk(
          fontSize: 11, fontWeight: FontWeight.w400,
        ),
      ),

      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: darkCard,
        indicatorColor: vvMist,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: vvPrimary, size: 22);
          }
          return const IconThemeData(color: vvMid, size: 22);
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return GoogleFonts.spaceGrotesk(
              fontSize: 11, fontWeight: FontWeight.w600, color: vvPrimary,
            );
          }
          return GoogleFonts.spaceGrotesk(
            fontSize: 11, fontWeight: FontWeight.w400, color: vvMid,
          );
        }),
      ),

      listTileTheme: const ListTileThemeData(
        tileColor: Colors.transparent,
        iconColor: vvMid,
        textColor: vvSoft,
      ),

      iconTheme: const IconThemeData(color: vvSoft, size: 22),

      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: vvPrimary,
        linearTrackColor: vvMist,
        circularTrackColor: vvMist,
      ),

      snackBarTheme: SnackBarThemeData(
        backgroundColor: darkElevated,
        contentTextStyle: GoogleFonts.spaceGrotesk(
          color: vvSoft, fontSize: 14,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        behavior: SnackBarBehavior.floating,
      ),

      dialogTheme: DialogThemeData(
        backgroundColor: darkSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        titleTextStyle: GoogleFonts.spaceGrotesk(
          fontSize: 18, fontWeight: FontWeight.w600, color: vvSoft,
        ),
        contentTextStyle: GoogleFonts.spaceGrotesk(
          fontSize: 14, color: vvMid,
        ),
      ),

      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: darkSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        elevation: 0,
      ),

      tabBarTheme: TabBarThemeData(
        labelColor: vvPrimary,
        unselectedLabelColor: vvMid,
        indicatorColor: vvPrimary,
        indicatorSize: TabBarIndicatorSize.label,
        labelStyle: GoogleFonts.spaceGrotesk(
          fontSize: 14, fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: GoogleFonts.spaceGrotesk(
          fontSize: 14, fontWeight: FontWeight.w400,
        ),
      ),

      popupMenuTheme: PopupMenuThemeData(
        color: darkElevated,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: GoogleFonts.spaceGrotesk(fontSize: 14, color: vvSoft),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────────────────
  // LIGHT THEME
  // ─────────────────────────────────────────────────────────────────────────

  static ThemeData get lightTheme {
    const scheme = ColorScheme(
      brightness: Brightness.light,

      // Primary — deep navy Vesper Violet
      primary:          navyMid,
      onPrimary:        lightCard,
      primaryContainer: vvPale,
      onPrimaryContainer: navy,

      // Secondary — cyan
      secondary:          cyan,
      onSecondary:        lightCard,
      secondaryContainer: cyanLight,
      onSecondaryContainer: Color(0xFF004D5E),

      // Tertiary — amber
      tertiary:          amber,
      onTertiary:        lightCard,
      tertiaryContainer: amberLight,
      onTertiaryContainer: Color(0xFF5C3800),

      // Error
      error:          red,
      onError:        lightCard,
      errorContainer: redLight,
      onErrorContainer: Color(0xFF7D0000),

      // Surfaces
      surface:          lightCard,
      onSurface:        navy,
      surfaceContainerHighest: vvPale,
      surfaceContainerHigh:    lightSurface,
      surfaceContainer:        lightSurface,
      surfaceContainerLow:     lightBg,
      surfaceContainerLowest:  lightCard,

      // Outline
      outline:        navyMid,
      outlineVariant: vvSoft,

      // Inverse
      inverseSurface:   navy,
      onInverseSurface: lightBg,
      inversePrimary:   vvSoft,

      // Scrim & shadow
      scrim:  Color(0x800C0D14),
      shadow: Color(0xFF000000),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: scheme,
      scaffoldBackgroundColor: lightBg,
      textTheme: _buildTextTheme(navy, navyMid),
      primaryTextTheme: _buildTextTheme(navy, navyMid),

      appBarTheme: AppBarTheme(
        backgroundColor: lightBg,
        foregroundColor: navy,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.dark,
        ),
        titleTextStyle: GoogleFonts.spaceGrotesk(
          fontSize: 18, fontWeight: FontWeight.w600, color: navy,
        ),
        iconTheme: const IconThemeData(color: navy, size: 22),
      ),

      cardTheme: CardThemeData(
        color: lightCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: vvPale, width: 1),
        ),
        margin: EdgeInsets.zero,
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: lightCard,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: vvSoft),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: vvSoft),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: navyMid, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: red, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        hintStyle: GoogleFonts.spaceGrotesk(color: navyMid, fontSize: 14),
        prefixIconColor: navyMid,
        suffixIconColor: navyMid,
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: navy,
          foregroundColor: lightCard,
          minimumSize: const Size(double.infinity, 52),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
          elevation: 0,
          textStyle: GoogleFonts.spaceGrotesk(
            fontSize: 15, fontWeight: FontWeight.w600,
          ),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: navy,
          minimumSize: const Size(double.infinity, 52),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
          side: const BorderSide(color: vvSoft, width: 1.5),
          textStyle: GoogleFonts.spaceGrotesk(
            fontSize: 15, fontWeight: FontWeight.w600,
          ),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: navyMid,
          textStyle: GoogleFonts.spaceGrotesk(
            fontSize: 14, fontWeight: FontWeight.w600,
          ),
        ),
      ),

      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: navy,
        foregroundColor: lightCard,
        elevation: 0,
        shape: CircleBorder(),
      ),

      chipTheme: ChipThemeData(
        backgroundColor: lightSurface,
        selectedColor: navy,
        disabledColor: vvPale,
        labelStyle: GoogleFonts.spaceGrotesk(
          fontSize: 12, fontWeight: FontWeight.w500, color: navy,
        ),
        secondaryLabelStyle: GoogleFonts.spaceGrotesk(
          fontSize: 12, fontWeight: FontWeight.w500, color: lightCard,
        ),
        side: const BorderSide(color: vvSoft),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      ),

      dividerTheme: const DividerThemeData(
        color: vvPale,
        thickness: 1,
        space: 1,
      ),

      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return lightCard;
          return navyMid;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return navy;
          return vvPale;
        }),
        trackOutlineColor: WidgetStateProperty.all(vvSoft),
      ),

      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: lightCard,
        selectedItemColor: navy,
        unselectedItemColor: navyMid,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        selectedLabelStyle: GoogleFonts.spaceGrotesk(
          fontSize: 11, fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: GoogleFonts.spaceGrotesk(
          fontSize: 11, fontWeight: FontWeight.w400,
        ),
      ),

      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: lightCard,
        indicatorColor: vvPale,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: navy, size: 22);
          }
          return const IconThemeData(color: navyMid, size: 22);
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return GoogleFonts.spaceGrotesk(
              fontSize: 11, fontWeight: FontWeight.w600, color: navy,
            );
          }
          return GoogleFonts.spaceGrotesk(
            fontSize: 11, fontWeight: FontWeight.w400, color: navyMid,
          );
        }),
      ),

      listTileTheme: const ListTileThemeData(
        tileColor: Colors.transparent,
        iconColor: navyMid,
        textColor: navy,
      ),

      iconTheme: const IconThemeData(color: navy, size: 22),

      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: navyMid,
        linearTrackColor: vvPale,
        circularTrackColor: vvPale,
      ),

      snackBarTheme: SnackBarThemeData(
        backgroundColor: navy,
        contentTextStyle: GoogleFonts.spaceGrotesk(
          color: lightCard, fontSize: 14,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        behavior: SnackBarBehavior.floating,
      ),

      dialogTheme: DialogThemeData(
        backgroundColor: lightCard,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        titleTextStyle: GoogleFonts.spaceGrotesk(
          fontSize: 18, fontWeight: FontWeight.w600, color: navy,
        ),
        contentTextStyle: GoogleFonts.spaceGrotesk(
          fontSize: 14, color: navyMid,
        ),
      ),

      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: lightCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        elevation: 0,
      ),

      tabBarTheme: TabBarThemeData(
        labelColor: navy,
        unselectedLabelColor: navyMid,
        indicatorColor: navy,
        indicatorSize: TabBarIndicatorSize.label,
        labelStyle: GoogleFonts.spaceGrotesk(
          fontSize: 14, fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: GoogleFonts.spaceGrotesk(
          fontSize: 14, fontWeight: FontWeight.w400,
        ),
      ),

      popupMenuTheme: PopupMenuThemeData(
        color: lightCard,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: GoogleFonts.spaceGrotesk(fontSize: 14, color: navy),
      ),
    );
  }
}
