import 'package:flutter/material.dart';

/// Neon color constants for the app
/// Theme: Extreme neon colors (blue, orange, white) on black background
class AppColors {
  // Private constructor to prevent instantiation
  AppColors._();

  // === Primary Neon Colors ===

  /// Neon Blue - Primary brand color
  static const Color neonBlue = Color(0xFF00F0FF);
  static const Color neonBlueDark = Color(0xFF00B8D4);
  static const Color neonBlueLight = Color(0xFF64FFFF);
  static const Color neonBlueGlow = Color(0xFF00E5FF);

  /// Neon Orange - Accent color
  static const Color neonOrange = Color(0xFFFF6B00);
  static const Color neonOrangeDark = Color(0xFFFF5722);
  static const Color neonOrangeLight = Color(0xFFFF9E40);
  static const Color neonOrangeGlow = Color(0xFFFF7043);

  /// Pure White - For text and highlights
  static const Color neonWhite = Color(0xFFFFFFFF);
  static const Color offWhite = Color(0xFFE0E0E0);

  // === Background Colors ===

  /// Pure Black - Primary background
  static const Color black = Color(0xFF000000);
  static const Color blackLight = Color(0xFF121212);
  static const Color blackDark = Color(0xFF0A0A0A);

  /// Dark grays for surfaces
  static const Color surface = Color(0xFF1A1A1A);
  static const Color surfaceContainer = Color(0xFF242424);
  static const Color surfaceContainerHigh = Color(0xFF2E2E2E);

  // === Status Colors ===

  /// Success - Neon Green
  static const Color success = Color(0xFF00FF41);
  static const Color successDark = Color(0xFF00E676);

  /// Warning - Neon Yellow
  static const Color warning = Color(0xFFFFEB3B);
  static const Color warningDark = Color(0xFFFDD835);

  /// Error - Neon Red
  static const Color error = Color(0xFFFF0055);
  static const Color errorDark = Color(0xFFFF1744);

  /// Info - Neon Cyan
  static const Color info = Color(0xFF00E5FF);
  static const Color infoDark = Color(0xFF00B8D4);

  // === Gradient Combinations ===

  /// Blue to Orange gradient
  static const LinearGradient blueOrangeGradient = LinearGradient(
    colors: [neonBlue, neonOrange],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Orange to Blue gradient
  static const LinearGradient orangeBlueGradient = LinearGradient(
    colors: [neonOrange, neonBlue],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Blue to White gradient
  static const LinearGradient blueWhiteGradient = LinearGradient(
    colors: [neonBlue, neonWhite],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Triple neon gradient
  static const LinearGradient tripleNeonGradient = LinearGradient(
    colors: [neonBlue, neonOrange, neonWhite],
    stops: [0.0, 0.5, 1.0],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Dark gradient background
  static const LinearGradient darkGradient = LinearGradient(
    colors: [black, surface],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  // === Overlay Colors ===

  /// Semi-transparent overlays
  static const Color overlayLight = Color(0x1AFFFFFF);
  static const Color overlayMedium = Color(0x33FFFFFF);
  static const Color overlayHeavy = Color(0x66FFFFFF);

  /// Neon glow overlays
  static const Color glowBlue = Color(0x3300F0FF);
  static const Color glowOrange = Color(0x33FF6B00);

  // === Border Colors ===

  /// Neon borders
  static const Color borderBlue = neonBlue;
  static const Color borderOrange = neonOrange;
  static const Color borderWhite = Color(0x44FFFFFF);
  static const Color borderDark = Color(0x33FFFFFF);
}
