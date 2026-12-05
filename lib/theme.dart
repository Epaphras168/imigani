// All the design tokens for Imigani live here, in one place.
// Keep the design flat: no gradients, solid colours only.
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  AppColors._();

  static const background = Color(0xFFFAF6F1); // warm cream page behind everything
  static const surface = Color(0xFFFFFFFF); // white cards, inputs, bars
  static const ink = Color(0xFF2B2018); // dark brown: main text and icons
  static const inkMuted = Color(0xFF7A6A5B); // soft brown: secondary text
  static const line = Color(0xFFEADFD2); // hairlines and dividers
  static const lineStrong = Color(0xFFD8C9B8); // outlines that must be seen (secondary button)
  static const ember = Color(0xFFC8651B); // burnt orange: the one accent
  static const onAccent = Color(0xFFFFFFFF); // text and icons that sit on ember
  static const clay = Color(0xFF9B4E3B);
  static const moss = Color(0xFF5B7A63);

  /// Readable red for errors and "sign out".
  static const danger = Color(0xFFB9412C);

  /// Ember tinted onto the background, for small avatar circles.
  static final tintEmber = tint(ember);

  /// A story's colour as a calm tint: the colour at 18% over [background].
  /// Used for badges and cards so the story colours don't shout.
  static Color tint(Color c) => Color.alphaBlend(c.withValues(alpha: 0.16), background);

  /// The same colour nudged toward [ink] so an icon on a [tint] stays readable.
  static Color onTint(Color c) => Color.lerp(c, ink, 0.2)!;
}

class AppRadius {
  AppRadius._();

  static const input = 12.0;
  static const button = 14.0;
  static const card = 16.0;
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
    Color color = AppColors.ink,
  }) {
    return GoogleFonts.fraunces(fontSize: size, fontWeight: weight, fontStyle: style, color: color);
  }

  /// Work Sans is every bit of UI chrome: labels, buttons, nav, form fields.
  static TextStyle workSans({
    double size = 15,
    FontWeight weight = FontWeight.w500,
    Color color = AppColors.ink,
  }) {
    return GoogleFonts.workSans(fontSize: size, fontWeight: weight, color: color);
  }

  /// Literata is used only for long-form reading: story body text,
  /// descriptions, taglines. Never for buttons or nav labels.
  static TextStyle literata({
    double size = 16,
    FontWeight weight = FontWeight.w400,
    FontStyle style = FontStyle.normal,
    Color color = AppColors.ink,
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
