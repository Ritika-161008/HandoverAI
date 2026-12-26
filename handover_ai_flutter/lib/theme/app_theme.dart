// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Official HandoverAI brand colour system.
///
/// Target visual balance: ~80% light foundation surfaces, ~20% dark accents.
class AppColors {
  const AppColors._();

  // Primary brand
  static const Color burntTerracotta = Color(0xFFB8795B);
  static const Color mutedSage = Color(0xFF7D8B70);

  // Supporting accents
  static const Color deepTerracotta = Color(0xFFA66C50);
  static const Color deepOlive = Color(0xFF41483B);
  static const Color dustyPeach = Color(0xFFD8A78C);
  static const Color softSage = Color(0xFFC5CBB6);

  // Light foundation
  static const Color warmIvory = Color(0xFFF7F1E8);
  static const Color softWhite = Color(0xFFFFFCF7);
  static const Color warmBeige = Color(0xFFE8DCCB);

  // Dark foundation
  static const Color deepEspresso = Color(0xFF342820);
  static const Color darkClay = Color(0xFF8E5039);

  // Semantic aliases built strictly from the official palette
  static const Color background = warmIvory;
  static const Color surface = softWhite;
  static const Color surfaceMuted = warmBeige;

  static const Color primary = burntTerracotta;
  static const Color primaryDark = deepTerracotta;
  static const Color secondary = deepOlive;

  static const Color sage = mutedSage;
  static const Color sageDark = deepOlive;
  static const Color sageLight = softSage;

  static const Color border = warmBeige;
  static const Color borderStrong = Color(0x38342820); // Deep Espresso @ 22%

  static const Color textPrimary = deepEspresso;
  static const Color textSecondary = Color(0xC7342820); // Deep Espresso @ 78%
  static const Color textMuted = Color(0xAD342820); // Deep Espresso @ 68% (AA)

  // Soft tinted fills derived from official colours (keeps ~80% light balance)
  static Color get terracottaTint => dustyPeach.withValues(alpha: 0.26);
  static Color get sageTint => softSage.withValues(alpha: 0.42);
  static Color get beigeTint => warmBeige.withValues(alpha: 0.68);
  static Color get darkClayTint => darkClay.withValues(alpha: 0.13);

  // Status & priority indicators
  static const Color statusCompleted = mutedSage;
  static const Color statusPendingBg = warmBeige;
  static const Color statusPendingText = deepEspresso;
  static const Color priorityHigh = darkClay;
  static const Color priorityMedium = burntTerracotta;
  static const Color priorityLow = mutedSage;
}

class AppThemePalette {
  const AppThemePalette({
    required this.pageBackground,
    required this.cardSurface,
    required this.elevatedSurface,
    required this.inputSurface,
    required this.surfaceMuted,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.border,
    required this.borderStrong,
    required this.hoverSurface,
    required this.splashSurface,
    required this.primaryAction,
    required this.primaryActionHover,
    required this.champagne,
    required this.secondaryAccent,
    required this.success,
    required this.warning,
    required this.error,
    required this.infoSurface,
    required this.infoBorder,
    required this.filterSelectedSurface,
    required this.filterSelectedForeground,
    required this.emptyIconSurface,
    required this.emptyIconForeground,
    required this.priorityHighSurface,
    required this.priorityHighForeground,
    required this.priorityHighAccent,
    required this.priorityMediumSurface,
    required this.priorityMediumForeground,
    required this.priorityMediumAccent,
    required this.priorityLowSurface,
    required this.priorityLowForeground,
    required this.priorityLowAccent,
    required this.categorySurface,
    required this.statusPendingSurface,
    required this.statusPendingForeground,
    required this.statusInProgressForeground,
    required this.statusCompletedForeground,
    required this.terracottaTint,
    required this.sageTint,
    required this.darkClayTint,
    required this.navigationSurface,
    required this.navigationForeground,
    required this.navigationMutedForeground,
    required this.navigationCaptionForeground,
    required this.navigationDivider,
    required this.navigationControlBorder,
    required this.navigationCardSurface,
    required this.navigationCardBorder,
    required this.navigationStatusDot,
    required this.navigationActiveSurface,
    required this.navigationActiveHoverSurface,
    required this.navigationHoverSurface,
    required this.navigationSplashSurface,
    required this.navigationActiveIcon,
    required this.navigationIcon,
    required this.navigationActiveForeground,
    required this.navigationInactiveForeground,
    required this.navigationActiveBadgeSurface,
    required this.navigationInactiveBadgeSurface,
    required this.navigationBadgeForeground,
    required this.navigationActiveBadgeForeground,
  });

  final Color pageBackground;
  final Color cardSurface;
  final Color elevatedSurface;
  final Color inputSurface;
  final Color surfaceMuted;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color border;
  final Color borderStrong;
  final Color hoverSurface;
  final Color splashSurface;
  final Color primaryAction;
  final Color primaryActionHover;
  final Color champagne;
  final Color secondaryAccent;
  final Color success;
  final Color warning;
  final Color error;
  final Color infoSurface;
  final Color infoBorder;
  final Color filterSelectedSurface;
  final Color filterSelectedForeground;
  final Color emptyIconSurface;
  final Color emptyIconForeground;
  final Color priorityHighSurface;
  final Color priorityHighForeground;
  final Color priorityHighAccent;
  final Color priorityMediumSurface;
  final Color priorityMediumForeground;
  final Color priorityMediumAccent;
  final Color priorityLowSurface;
  final Color priorityLowForeground;
  final Color priorityLowAccent;
  final Color categorySurface;
  final Color statusPendingSurface;
  final Color statusPendingForeground;
  final Color statusInProgressForeground;
  final Color statusCompletedForeground;
  final Color terracottaTint;
  final Color sageTint;
  final Color darkClayTint;
  final Color navigationSurface;
  final Color navigationForeground;
  final Color navigationMutedForeground;
  final Color navigationCaptionForeground;
  final Color navigationDivider;
  final Color navigationControlBorder;
  final Color navigationCardSurface;
  final Color navigationCardBorder;
  final Color navigationStatusDot;
  final Color navigationActiveSurface;
  final Color navigationActiveHoverSurface;
  final Color navigationHoverSurface;
  final Color navigationSplashSurface;
  final Color navigationActiveIcon;
  final Color navigationIcon;
  final Color navigationActiveForeground;
  final Color navigationInactiveForeground;
  final Color navigationActiveBadgeSurface;
  final Color navigationInactiveBadgeSurface;
  final Color navigationBadgeForeground;
  final Color navigationActiveBadgeForeground;

  static const light = AppThemePalette(
    pageBackground: AppColors.warmIvory,
    cardSurface: AppColors.softWhite,
    elevatedSurface: AppColors.softWhite,
    inputSurface: AppColors.softWhite,
    surfaceMuted: AppColors.warmBeige,
    textPrimary: AppColors.deepEspresso,
    textSecondary: AppColors.textSecondary,
    textMuted: AppColors.textMuted,
    border: AppColors.warmBeige,
    borderStrong: AppColors.borderStrong,
    hoverSurface: Color(0x59E8DCCB),
    splashSurface: Color(0x40D8A78C),
    primaryAction: AppColors.burntTerracotta,
    primaryActionHover: AppColors.deepTerracotta,
    champagne: AppColors.dustyPeach,
    secondaryAccent: AppColors.mutedSage,
    success: AppColors.mutedSage,
    warning: AppColors.burntTerracotta,
    error: AppColors.darkClay,
    infoSurface: Color(0x59C5CBB6),
    infoBorder: Color(0x527D8B70),
    filterSelectedSurface: AppColors.deepEspresso,
    filterSelectedForeground: AppColors.softWhite,
    emptyIconSurface: Color(0xA6E8DCCB),
    emptyIconForeground: AppColors.deepEspresso,
    priorityHighSurface: Color(0x218E5039),
    priorityHighForeground: AppColors.darkClay,
    priorityHighAccent: AppColors.priorityHigh,
    priorityMediumSurface: Color(0x42D8A78C),
    priorityMediumForeground: AppColors.deepEspresso,
    priorityMediumAccent: AppColors.priorityMedium,
    priorityLowSurface: Color(0x6BC5CBB6),
    priorityLowForeground: AppColors.deepOlive,
    priorityLowAccent: AppColors.priorityLow,
    categorySurface: Color(0xADE8DCCB),
    statusPendingSurface: AppColors.warmBeige,
    statusPendingForeground: AppColors.deepEspresso,
    statusInProgressForeground: AppColors.deepEspresso,
    statusCompletedForeground: AppColors.deepOlive,
    terracottaTint: Color(0x42D8A78C),
    sageTint: Color(0x6BC5CBB6),
    darkClayTint: Color(0x218E5039),
    navigationSurface: AppColors.deepEspresso,
    navigationForeground: AppColors.warmIvory,
    navigationMutedForeground: Color(0x94F7F1E8),
    navigationCaptionForeground: Color(0xA6F7F1E8),
    navigationDivider: Color(0x1FF7F1E8),
    navigationControlBorder: Color(0x3DF7F1E8),
    navigationCardSurface: Color(0x0FFFFCF7),
    navigationCardBorder: Color(0x1FF7F1E8),
    navigationStatusDot: AppColors.mutedSage,
    navigationActiveSurface: Color(0x33B8795B),
    navigationActiveHoverSurface: Color(0x3DB8795B),
    navigationHoverSurface: Color(0x14F7F1E8),
    navigationSplashSurface: Color(0x2EB8795B),
    navigationActiveIcon: AppColors.dustyPeach,
    navigationIcon: Color(0xB8F7F1E8),
    navigationActiveForeground: AppColors.warmIvory,
    navigationInactiveForeground: Color(0xD6F7F1E8),
    navigationActiveBadgeSurface: AppColors.burntTerracotta,
    navigationInactiveBadgeSurface: Color(0x24FFFCF7),
    navigationBadgeForeground: AppColors.softWhite,
    navigationActiveBadgeForeground: AppColors.softWhite,
  );

  static const dark = AppThemePalette(
    pageBackground: Color(0xFF171512),
    cardSurface: Color(0xFF211C19),
    elevatedSurface: Color(0xFF2B231F),
    inputSurface: Color(0xFF29231F),
    surfaceMuted: Color(0xFF352C27),
    textPrimary: Color(0xFFF5E8D8),
    textSecondary: Color(0xFFBEB0A2),
    textMuted: Color(0xFFA99A8B),
    border: Color(0xFF44372F),
    borderStrong: Color(0xFF5A483D),
    hoverSurface: Color(0xFF352A24),
    splashSurface: Color(0x40D18A68),
    primaryAction: Color(0xFFB96F50),
    primaryActionHover: Color(0xFFD18A68),
    champagne: Color(0xFFE9C6A8),
    secondaryAccent: Color(0xFFA9BD9A),
    success: Color(0xFF91B68C),
    warning: Color(0xFFE4B36C),
    error: Color(0xFFDB8580),
    infoSurface: Color(0xFF293129),
    infoBorder: Color(0xFF52614C),
    filterSelectedSurface: Color(0xFF513629),
    filterSelectedForeground: Color(0xFFE9C6A8),
    emptyIconSurface: Color(0xFF332922),
    emptyIconForeground: Color(0xFFE9C6A8),
    priorityHighSurface: Color(0xFF3B2828),
    priorityHighForeground: Color(0xFFDB8580),
    priorityHighAccent: Color(0xFFDB8580),
    priorityMediumSurface: Color(0xFF3D2C24),
    priorityMediumForeground: Color(0xFFE4B36C),
    priorityMediumAccent: Color(0xFFE4B36C),
    priorityLowSurface: Color(0xFF293129),
    priorityLowForeground: Color(0xFFA9BD9A),
    priorityLowAccent: Color(0xFF91B68C),
    categorySurface: Color(0xFF302923),
    statusPendingSurface: Color(0xFF302A25),
    statusPendingForeground: Color(0xFFBEB0A2),
    statusInProgressForeground: Color(0xFFE4B36C),
    statusCompletedForeground: Color(0xFF91B68C),
    terracottaTint: Color(0xFF3D2B24),
    sageTint: Color(0xFF293129),
    darkClayTint: Color(0xFF3B2828),
    navigationSurface: Color(0xFF1D1916),
    navigationForeground: Color(0xFFF5E8D8),
    navigationMutedForeground: Color(0xFFBEB0A2),
    navigationCaptionForeground: Color(0xFFBEB0A2),
    navigationDivider: Color(0xFF44372F),
    navigationControlBorder: Color(0xFF5A483D),
    navigationCardSurface: Color(0xFF25201C),
    navigationCardBorder: Color(0xFF40342D),
    navigationStatusDot: Color(0xFF91B68C),
    navigationActiveSurface: Color(0xFF452C23),
    navigationActiveHoverSurface: Color(0xFF573629),
    navigationHoverSurface: Color(0xFF29231F),
    navigationSplashSurface: Color(0x40D18A68),
    navigationActiveIcon: Color(0xFFE9C6A8),
    navigationIcon: Color(0xFFBEB0A2),
    navigationActiveForeground: Color(0xFFF5E8D8),
    navigationInactiveForeground: Color(0xFFBEB0A2),
    navigationActiveBadgeSurface: Color(0xFFB96F50),
    navigationInactiveBadgeSurface: Color(0xFF3A302B),
    navigationBadgeForeground: Color(0xFFF5E8D8),
    navigationActiveBadgeForeground: Color(0xFF171512),
  );

  static AppThemePalette of(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? dark : light;
}

/// Consistent spacing and shape scale.
class AppSpacing {
  const AppSpacing._();

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;

  static const double radiusSm = 10;
  static const double radiusMd = 14;
  static const double radiusLg = 18;
  static const double radiusPill = 999;

  static const double desktopBreakpoint = 840;
  static const double maxContentWidth = 1020;

  static List<BoxShadow> get softShadow => [
    BoxShadow(
      color: AppColors.deepEspresso.withValues(alpha: 0.045),
      blurRadius: 18,
      offset: const Offset(0, 4),
    ),
    BoxShadow(
      color: AppColors.deepEspresso.withValues(alpha: 0.025),
      blurRadius: 4,
      offset: const Offset(0, 1),
    ),
  ];
}

/// Reusable button hierarchy styles matching the official brand identity.
class AppButtonStyles {
  const AppButtonStyles._();

  /// Secondary button: Deep Olive background with crisp Soft White text.
  static ButtonStyle secondary(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final palette = AppThemePalette.of(context);
    final textTheme = Theme.of(context).textTheme;
    return FilledButton.styleFrom(
      backgroundColor: colors.secondary,
      foregroundColor: colors.onSecondary,
      disabledBackgroundColor: palette.surfaceMuted,
      disabledForegroundColor: palette.textMuted,
      elevation: 0,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      textStyle: textTheme.labelLarge,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      ),
    ).copyWith(
      overlayColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.hovered) ||
            states.contains(WidgetState.pressed)) {
          return colors.onSecondary.withValues(alpha: 0.12);
        }
        return null;
      }),
    );
  }
}

class AppTheme {
  const AppTheme._();

  static TextTheme _buildTextTheme({bool isDark = false}) {
    final baseBody = GoogleFonts.plusJakartaSansTextTheme();
    final displayFont = GoogleFonts.fraunces();
    final palette = isDark ? AppThemePalette.dark : AppThemePalette.light;
    final primaryText = palette.textPrimary;
    final secondaryText = palette.textSecondary;
    final mutedText = palette.textMuted;

    return baseBody
        .copyWith(
          displayLarge: displayFont.copyWith(
            fontSize: 38,
            fontWeight: FontWeight.w500,
            letterSpacing: -0.6,
            height: 1.15,
            color: primaryText,
          ),
          headlineLarge: displayFont.copyWith(
            fontSize: 30,
            fontWeight: FontWeight.w500,
            letterSpacing: -0.4,
            height: 1.2,
            color: primaryText,
          ),
          headlineMedium: displayFont.copyWith(
            fontSize: 24,
            fontWeight: FontWeight.w500,
            letterSpacing: -0.3,
            height: 1.25,
            color: primaryText,
          ),
          headlineSmall: displayFont.copyWith(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            letterSpacing: -0.2,
            height: 1.3,
            color: primaryText,
          ),
          titleLarge: GoogleFonts.plusJakartaSans(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.1,
            height: 1.35,
            color: primaryText,
          ),
          titleMedium: GoogleFonts.plusJakartaSans(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            height: 1.4,
            color: primaryText,
          ),
          titleSmall: GoogleFonts.plusJakartaSans(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.1,
            height: 1.35,
            color: secondaryText,
          ),
          bodyLarge: GoogleFonts.plusJakartaSans(
            fontSize: 15,
            fontWeight: FontWeight.w400,
            height: 1.55,
            color: primaryText,
          ),
          bodyMedium: GoogleFonts.plusJakartaSans(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            height: 1.5,
            color: primaryText,
          ),
          bodySmall: GoogleFonts.plusJakartaSans(
            fontSize: 12.5,
            fontWeight: FontWeight.w400,
            height: 1.45,
            color: secondaryText,
          ),
          labelLarge: GoogleFonts.plusJakartaSans(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.1,
            color: primaryText,
          ),
          labelMedium: GoogleFonts.plusJakartaSans(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.15,
            color: secondaryText,
          ),
          labelSmall: GoogleFonts.plusJakartaSans(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.25,
            color: mutedText,
          ),
        )
        .apply(
          bodyColor: primaryText,
          displayColor: primaryText,
        );
  }

  static ThemeData get lightTheme {
    final textTheme = _buildTextTheme();
    final colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.burntTerracotta,
      onPrimary: AppColors.softWhite,
      primaryContainer: AppColors.dustyPeach,
      onPrimaryContainer: AppColors.deepEspresso,
      secondary: AppColors.deepOlive,
      onSecondary: AppColors.softWhite,
      secondaryContainer: AppColors.softSage,
      onSecondaryContainer: AppColors.deepOlive,
      error: AppColors.darkClay,
      onError: AppColors.softWhite,
      errorContainer: AppColors.dustyPeach.withValues(alpha: 0.35),
      onErrorContainer: AppColors.darkClay,
      surface: AppColors.softWhite,
      onSurface: AppColors.deepEspresso,
      onSurfaceVariant: AppColors.textSecondary,
      outline: AppColors.warmBeige,
      outlineVariant: AppColors.warmBeige,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.warmIvory,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.softWhite,
        foregroundColor: AppColors.deepEspresso,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.headlineSmall,
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.warmBeige,
        thickness: 1,
        space: 1,
      ),
      cardTheme: CardThemeData(
        color: AppColors.softWhite,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          side: const BorderSide(color: AppColors.warmBeige),
        ),
      ),
      // Primary button: Burnt Terracotta with readable Soft White text.
      elevatedButtonTheme: ElevatedButtonThemeData(
        style:
            FilledButton.styleFrom(
              backgroundColor: AppColors.burntTerracotta,
              foregroundColor: AppColors.softWhite,
              disabledBackgroundColor: AppColors.warmBeige,
              disabledForegroundColor: AppColors.textMuted,
              elevation: 0,
              shadowColor: Colors.transparent,
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 15),
              textStyle: textTheme.labelLarge,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              ),
            ).copyWith(
              backgroundColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.disabled)) {
                  return AppColors.warmBeige;
                }
                if (states.contains(WidgetState.hovered) ||
                    states.contains(WidgetState.pressed)) {
                  return AppColors.deepTerracotta;
                }
                return AppColors.burntTerracotta;
              }),
            ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style:
            FilledButton.styleFrom(
              backgroundColor: AppColors.burntTerracotta,
              foregroundColor: AppColors.softWhite,
              disabledBackgroundColor: AppColors.warmBeige,
              disabledForegroundColor: AppColors.textMuted,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 15),
              textStyle: textTheme.labelLarge,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              ),
            ).copyWith(
              backgroundColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.disabled)) {
                  return AppColors.warmBeige;
                }
                if (states.contains(WidgetState.hovered) ||
                    states.contains(WidgetState.pressed)) {
                  return AppColors.deepTerracotta;
                }
                return AppColors.burntTerracotta;
              }),
            ),
      ),
      // Tertiary button: transparent with an understated Warm Beige border.
      outlinedButtonTheme: OutlinedButtonThemeData(
        style:
            OutlinedButton.styleFrom(
              foregroundColor: AppColors.deepEspresso,
              backgroundColor: Colors.transparent,
              side: BorderSide(color: AppColors.borderStrong),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              textStyle: textTheme.labelLarge,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              ),
            ).copyWith(
              overlayColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.hovered) ||
                    states.contains(WidgetState.pressed)) {
                  return AppColors.warmBeige.withValues(alpha: 0.45);
                }
                return null;
              }),
            ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.darkClay,
          textStyle: textTheme.labelLarge,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.softWhite,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        hintStyle: textTheme.bodyMedium?.copyWith(color: AppColors.textMuted),
        labelStyle: textTheme.bodyMedium?.copyWith(
          color: AppColors.textSecondary,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          borderSide: const BorderSide(color: AppColors.warmBeige),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          borderSide: const BorderSide(color: AppColors.warmBeige),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          borderSide: const BorderSide(
            color: AppColors.burntTerracotta,
            width: 1.5,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          borderSide: const BorderSide(color: AppColors.darkClay),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          borderSide: const BorderSide(color: AppColors.darkClay, width: 1.5),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.softWhite,
        selectedColor: AppColors.softSage,
        side: const BorderSide(color: AppColors.warmBeige),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
        ),
        labelStyle: textTheme.labelMedium!,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.deepEspresso,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: AppColors.warmIvory,
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.softWhite,
        indicatorColor: AppColors.burntTerracotta.withValues(alpha: 0.16),
        elevation: 0,
        height: 68,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return textTheme.labelSmall!.copyWith(
            color: isSelected
                ? AppColors.darkClay
                : AppColors.deepEspresso.withValues(alpha: 0.68),
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return IconThemeData(
            size: 22,
            color: isSelected
                ? AppColors.burntTerracotta
                : AppColors.deepEspresso.withValues(alpha: 0.65),
          );
        }),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.softWhite,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          side: const BorderSide(color: AppColors.warmBeige),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    final palette = AppThemePalette.dark;
    final textTheme = _buildTextTheme(isDark: true);
    final colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: palette.primaryAction,
      onPrimary: palette.pageBackground,
      primaryContainer: palette.filterSelectedSurface,
      onPrimaryContainer: palette.champagne,
      secondary: palette.secondaryAccent,
      onSecondary: palette.pageBackground,
      secondaryContainer: palette.priorityLowSurface,
      onSecondaryContainer: palette.success,
      error: palette.error,
      onError: palette.pageBackground,
      errorContainer: palette.priorityHighSurface,
      onErrorContainer: palette.error,
      surface: palette.cardSurface,
      onSurface: palette.textPrimary,
      onSurfaceVariant: palette.textSecondary,
      outline: palette.borderStrong,
      outlineVariant: palette.border,
    );
    final darkButtonStyle =
        FilledButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          disabledBackgroundColor: palette.surfaceMuted,
          disabledForegroundColor: palette.textMuted,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 15),
          textStyle: textTheme.labelLarge,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          ),
        ).copyWith(
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return palette.surfaceMuted;
            }
            if (states.contains(WidgetState.hovered) ||
                states.contains(WidgetState.pressed)) {
              return palette.primaryActionHover;
            }
            return colorScheme.primary;
          }),
        );

    return lightTheme.copyWith(
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: palette.pageBackground,
      canvasColor: colorScheme.surface,
      textTheme: textTheme,
      iconTheme: IconThemeData(color: palette.textPrimary),
      appBarTheme: AppBarTheme(
        backgroundColor: palette.navigationSurface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.headlineSmall,
      ),
      dividerTheme: DividerThemeData(color: palette.border),
      cardTheme: CardThemeData(
        color: colorScheme.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          side: BorderSide(color: palette.border),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(style: darkButtonStyle),
      filledButtonTheme: FilledButtonThemeData(style: darkButtonStyle),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style:
            OutlinedButton.styleFrom(
              foregroundColor: colorScheme.onSurface,
              backgroundColor: Colors.transparent,
              side: BorderSide(color: palette.borderStrong),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              textStyle: textTheme.labelLarge,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              ),
            ).copyWith(
              overlayColor: WidgetStatePropertyAll(palette.hoverSurface),
            ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colorScheme.primary,
          textStyle: textTheme.labelLarge,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: palette.inputSurface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        hintStyle: textTheme.bodyMedium?.copyWith(color: palette.textMuted),
        labelStyle: textTheme.bodyMedium?.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          borderSide: BorderSide(color: palette.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          borderSide: BorderSide(color: palette.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          borderSide: BorderSide(color: colorScheme.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          borderSide: BorderSide(color: colorScheme.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          borderSide: BorderSide(color: colorScheme.error, width: 1.5),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: palette.surfaceMuted,
        selectedColor: colorScheme.secondaryContainer,
        side: BorderSide(color: palette.border),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
        ),
        labelStyle: textTheme.labelMedium,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: palette.elevatedSurface,
        contentTextStyle: textTheme.bodyMedium,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: palette.navigationSurface,
        indicatorColor: palette.navigationActiveSurface,
        elevation: 0,
        height: 68,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return textTheme.labelSmall!.copyWith(
            color: isSelected
                ? palette.champagne
                : palette.navigationMutedForeground,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return IconThemeData(
            size: 22,
            color: isSelected
                ? palette.navigationActiveIcon
                : palette.navigationIcon,
          );
        }),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: palette.elevatedSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          side: BorderSide(color: palette.border),
        ),
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: colorScheme.primary,
        selectionColor: colorScheme.primary.withValues(alpha: 0.3),
        selectionHandleColor: colorScheme.primary,
      ),
    );
  }
}
