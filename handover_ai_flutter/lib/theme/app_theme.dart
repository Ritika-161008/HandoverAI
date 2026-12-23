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
    final textTheme = Theme.of(context).textTheme;
    return FilledButton.styleFrom(
      backgroundColor: AppColors.deepOlive,
      foregroundColor: AppColors.softWhite,
      disabledBackgroundColor: AppColors.warmBeige,
      disabledForegroundColor: AppColors.deepEspresso.withValues(alpha: 0.5),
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
          return AppColors.softWhite.withValues(alpha: 0.12);
        }
        return null;
      }),
    );
  }
}

class AppTheme {
  const AppTheme._();

  static TextTheme _buildTextTheme() {
    final baseBody = GoogleFonts.plusJakartaSansTextTheme();
    final displayFont = GoogleFonts.fraunces();

    return baseBody
        .copyWith(
          displayLarge: displayFont.copyWith(
            fontSize: 38,
            fontWeight: FontWeight.w500,
            letterSpacing: -0.6,
            height: 1.15,
            color: AppColors.deepEspresso,
          ),
          headlineLarge: displayFont.copyWith(
            fontSize: 30,
            fontWeight: FontWeight.w500,
            letterSpacing: -0.4,
            height: 1.2,
            color: AppColors.deepEspresso,
          ),
          headlineMedium: displayFont.copyWith(
            fontSize: 24,
            fontWeight: FontWeight.w500,
            letterSpacing: -0.3,
            height: 1.25,
            color: AppColors.deepEspresso,
          ),
          headlineSmall: displayFont.copyWith(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            letterSpacing: -0.2,
            height: 1.3,
            color: AppColors.deepEspresso,
          ),
          titleLarge: GoogleFonts.plusJakartaSans(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.1,
            height: 1.35,
            color: AppColors.deepEspresso,
          ),
          titleMedium: GoogleFonts.plusJakartaSans(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            height: 1.4,
            color: AppColors.deepEspresso,
          ),
          titleSmall: GoogleFonts.plusJakartaSans(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.1,
            height: 1.35,
            color: AppColors.textSecondary,
          ),
          bodyLarge: GoogleFonts.plusJakartaSans(
            fontSize: 15,
            fontWeight: FontWeight.w400,
            height: 1.55,
            color: AppColors.deepEspresso,
          ),
          bodyMedium: GoogleFonts.plusJakartaSans(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            height: 1.5,
            color: AppColors.deepEspresso,
          ),
          bodySmall: GoogleFonts.plusJakartaSans(
            fontSize: 12.5,
            fontWeight: FontWeight.w400,
            height: 1.45,
            color: AppColors.textSecondary,
          ),
          labelLarge: GoogleFonts.plusJakartaSans(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.1,
            color: AppColors.deepEspresso,
          ),
          labelMedium: GoogleFonts.plusJakartaSans(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.15,
            color: AppColors.textSecondary,
          ),
          labelSmall: GoogleFonts.plusJakartaSans(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.25,
            color: AppColors.textMuted,
          ),
        )
        .apply(
          bodyColor: AppColors.deepEspresso,
          displayColor: AppColors.deepEspresso,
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
}
