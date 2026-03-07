import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/app_colors.dart';

class AppTheme {
  AppTheme._();

  /// Extreme neon theme with black background
  static ThemeData get neonDark => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,

    // Color Scheme - Neon on Black
    colorScheme: const ColorScheme.dark(
      primary: AppColors.neonBlue,
      onPrimary: AppColors.black,
      primaryContainer: AppColors.neonBlueDark,
      onPrimaryContainer: AppColors.neonWhite,

      secondary: AppColors.neonOrange,
      onSecondary: AppColors.black,
      secondaryContainer: AppColors.neonOrangeDark,
      onSecondaryContainer: AppColors.neonWhite,

      tertiary: AppColors.neonWhite,
      onTertiary: AppColors.black,

      error: AppColors.error,
      onError: AppColors.neonWhite,
      errorContainer: AppColors.errorDark,

      surface: AppColors.black,
      onSurface: AppColors.neonWhite,
      onSurfaceVariant: AppColors.offWhite,

      surfaceContainerHighest: AppColors.surface,
      surfaceContainer: AppColors.surfaceContainer,
      surfaceContainerHigh: AppColors.surfaceContainerHigh,

      outline: AppColors.borderBlue,
      outlineVariant: AppColors.borderDark,

      shadow: AppColors.black,
      scrim: AppColors.black,

      inverseSurface: AppColors.neonWhite,
      onInverseSurface: AppColors.black,
      inversePrimary: AppColors.neonBlueDark,
    ),

    // Scaffold
    scaffoldBackgroundColor: AppColors.black,

    // AppBar Theme
    appBarTheme: const AppBarTheme(
      centerTitle: true,
      backgroundColor: AppColors.black,
      foregroundColor: AppColors.neonWhite,
      elevation: 0,
      shadowColor: AppColors.glowBlue,
      surfaceTintColor: AppColors.neonBlue,
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      iconTheme: IconThemeData(color: AppColors.neonBlue, size: 24),
      actionsIconTheme: IconThemeData(color: AppColors.neonOrange, size: 24),
      titleTextStyle: TextStyle(
        color: AppColors.neonWhite,
        fontSize: 20,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.2,
      ),
    ),

    // Card Theme
    cardTheme: const CardThemeData(
      color: AppColors.surface,
      shadowColor: AppColors.glowBlue,
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
        side: BorderSide(color: AppColors.borderBlue, width: 1),
      ),
    ),

    // Button Themes
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.neonBlue,
        foregroundColor: AppColors.black,
        elevation: 8,
        shadowColor: AppColors.glowBlue,
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.neonOrange,
        side: const BorderSide(color: AppColors.neonOrange, width: 2),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.neonWhite,
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.2,
        ),
      ),
    ),

    // Icon Theme
    iconTheme: const IconThemeData(color: AppColors.neonBlue, size: 24),

    // Text Theme
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        color: AppColors.neonWhite,
        fontSize: 57,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.5,
        shadows: [Shadow(color: AppColors.glowBlue, blurRadius: 20)],
      ),
      displayMedium: TextStyle(
        color: AppColors.neonWhite,
        fontSize: 45,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.5,
      ),
      displaySmall: TextStyle(
        color: AppColors.neonWhite,
        fontSize: 36,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.2,
      ),
      headlineLarge: TextStyle(
        color: AppColors.neonWhite,
        fontSize: 32,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.2,
      ),
      headlineMedium: TextStyle(
        color: AppColors.neonWhite,
        fontSize: 28,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.1,
      ),
      headlineSmall: TextStyle(
        color: AppColors.neonWhite,
        fontSize: 24,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.0,
      ),
      titleLarge: TextStyle(
        color: AppColors.neonBlue,
        fontSize: 22,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.0,
      ),
      titleMedium: TextStyle(
        color: AppColors.neonOrange,
        fontSize: 16,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.8,
      ),
      titleSmall: TextStyle(
        color: AppColors.neonWhite,
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.5,
      ),
      bodyLarge: TextStyle(
        color: AppColors.neonWhite,
        fontSize: 16,
        fontWeight: FontWeight.normal,
      ),
      bodyMedium: TextStyle(
        color: AppColors.offWhite,
        fontSize: 14,
        fontWeight: FontWeight.normal,
      ),
      bodySmall: TextStyle(
        color: AppColors.offWhite,
        fontSize: 12,
        fontWeight: FontWeight.normal,
      ),
      labelLarge: TextStyle(
        color: AppColors.neonBlue,
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.0,
      ),
      labelMedium: TextStyle(
        color: AppColors.neonOrange,
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.8,
      ),
      labelSmall: TextStyle(
        color: AppColors.offWhite,
        fontSize: 11,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.5,
      ),
    ),

    // Input Decoration Theme
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.neonBlue, width: 2),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.borderDark, width: 2),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.neonBlue, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.error, width: 2),
      ),
      labelStyle: const TextStyle(
        color: AppColors.neonBlue,
        fontWeight: FontWeight.w600,
      ),
      hintStyle: const TextStyle(color: AppColors.offWhite),
    ),

    // Floating Action Button Theme
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.neonOrange,
      foregroundColor: AppColors.black,
      elevation: 8,
      highlightElevation: 12,
    ),

    // Divider Theme
    dividerTheme: const DividerThemeData(
      color: AppColors.borderDark,
      thickness: 1,
    ),

    // Dialog Theme
    dialogTheme: const DialogThemeData(
      backgroundColor: AppColors.surface,
      elevation: 16,
      shadowColor: AppColors.glowBlue,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(20)),
        side: BorderSide(color: AppColors.neonBlue, width: 2),
      ),
    ),

    // BottomSheet Theme
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AppColors.surface,
      modalBackgroundColor: AppColors.surface,
      elevation: 16,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
    ),

    // SnackBar Theme
    snackBarTheme: SnackBarThemeData(
      backgroundColor: AppColors.surface,
      contentTextStyle: const TextStyle(
        color: AppColors.neonWhite,
        fontSize: 14,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: AppColors.neonOrange, width: 2),
      ),
      behavior: SnackBarBehavior.floating,
      elevation: 8,
    ),

    // Progress Indicator Theme
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: AppColors.neonBlue,
      circularTrackColor: AppColors.surface,
    ),

    // Checkbox Theme
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.neonBlue;
        }
        return AppColors.surface;
      }),
      checkColor: WidgetStateProperty.all(AppColors.black),
      side: const BorderSide(color: AppColors.neonBlue, width: 2),
    ),

    // Switch Theme
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.neonBlue;
        }
        return AppColors.offWhite;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.neonBlueDark;
        }
        return AppColors.surface;
      }),
    ),

    // Radio Theme
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.neonOrange;
        }
        return AppColors.offWhite;
      }),
    ),
  );

  /// Legacy light theme - redirects to neon dark
  static ThemeData get light => neonDark;

  /// Legacy dark theme - redirects to neon dark
  static ThemeData get dark => neonDark;
}
