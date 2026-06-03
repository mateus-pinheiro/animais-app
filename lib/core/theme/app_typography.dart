import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Typography tokens.
///
/// Titles/brand → Archivo (weights 800–900, UPPERCASE, tight tracking).
/// Body/interface → Hanken Grotesk (weights 400–700).
abstract final class AppTypography {
  static TextStyle archivo({
    required double fontSize,
    FontWeight fontWeight = FontWeight.w900,
    Color color = AppColors.tinta,
    double? height,
    double letterSpacing = -0.5,
  }) {
    return GoogleFonts.archivo(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  static TextStyle hanken({
    required double fontSize,
    FontWeight fontWeight = FontWeight.w400,
    Color color = AppColors.tinta,
    double? height,
    double? letterSpacing,
  }) {
    return GoogleFonts.hankenGrotesk(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  /// Display / hero headline (Archivo black, tight).
  static TextStyle display(double size, {Color color = AppColors.tinta}) =>
      archivo(fontSize: size, fontWeight: FontWeight.w900, color: color, height: 0.96);

  /// Small uppercase label (kicker / eyebrow), used over cards and headers.
  static TextStyle kicker({Color color = AppColors.inkMuted}) => hanken(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: color,
        letterSpacing: 2.0,
      );

  /// Uppercase stamped label used inside chips and buttons.
  static TextStyle stamp(double size, {Color color = AppColors.tinta}) => hanken(
        fontSize: size,
        fontWeight: FontWeight.w800,
        color: color,
        letterSpacing: 1.0,
      );

  static TextTheme textTheme() {
    return TextTheme(
      displayLarge: display(56),
      displayMedium: display(44),
      displaySmall: display(34),
      headlineMedium: archivo(fontSize: 28, fontWeight: FontWeight.w800),
      titleLarge: archivo(fontSize: 22, fontWeight: FontWeight.w800),
      bodyLarge: hanken(fontSize: 16, fontWeight: FontWeight.w400, height: 1.4),
      bodyMedium: hanken(fontSize: 14, fontWeight: FontWeight.w400, height: 1.4),
      labelLarge: stamp(14),
      labelMedium: hanken(fontSize: 13, fontWeight: FontWeight.w600),
      labelSmall: kicker(),
    );
  }
}
