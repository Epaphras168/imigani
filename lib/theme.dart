// All the design tokens for Imigani live here, in one place.
// Keep the design flat: no shadows/elevation, no gradients, solid colors only.
//
// The whole app lives at dusk: Imigani is told at bedtime, by lamplight, so
// every screen — not just Read/Listen — shares the same deep, warm palette.
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  AppColors._();

  static const dusk = Color(0xFF171A24);
  static const duskSurface = Color(0xFF1F2330);
  static const ember = Color(0xFFE8923E);
  static const clay = Color(0xFF9B4E3B);
  static const moss = Color(0xFF5B7A63);
  static const bone = Color(0xFFF3EEE0);
  static const boneMuted = Color(0xFFA6A08F);
  static const line = Color(0xFF2B2F3C);
}

class AppRadius {
  AppRadius._();

  static const input = 8.0;
  static const button = 10.0;
  static const card = 14.0;
  static const pill = 999.0;
}

class AppSpacing {
  AppSpacing._();

  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 24.0;
  static const xxl = 32.0;
}

class AppFont {
  AppFont._();

  /// Fraunces carries the app's personality: the wordmark, screen titles,
  /// and section headers. A storybook serif, never used for buttons or nav.
  static TextStyle fraunces({
    double size = 20,
    FontWeight weight = FontWeight.w600,
    FontStyle style = FontStyle.normal,
    Color color = AppColors.bone,
  }) {
    return GoogleFonts.fraunces(fontSize: size, fontWeight: weight, fontStyle: style, color: color);
  }

  /// Work Sans is every bit of UI chrome: labels, buttons, nav, form fields.
  static TextStyle workSans({
    double size = 15,
    FontWeight weight = FontWeight.w500,
    Color color = AppColors.bone,
  }) {
    return GoogleFonts.workSans(fontSize: size, fontWeight: weight, color: color);
  }

  /// Literata is used only for long-form reading: story body text,
  /// descriptions, taglines. Never for buttons or nav labels.
  static TextStyle literata({
    double size = 16,
    FontWeight weight = FontWeight.w400,
    FontStyle style = FontStyle.normal,
    Color color = AppColors.bone,
    double? height,
  }) {
    return GoogleFonts.literata(
      fontSize: size,
      fontWeight: weight,
      fontStyle: style,
      color: color,
      height: height,
    );
  }
}
