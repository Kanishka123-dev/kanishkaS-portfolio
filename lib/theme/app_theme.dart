import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Design tokens for the portfolio.
///
/// Concept: the page reads like a Dart `build()` method rendering itself
/// onto the screen — an IDE-dark canvas, a warm "cursor" accent, and a
/// cool secondary accent, with a monospace face reserved for code-flavoured
/// labels (constructor signatures, tags, nav items).
class AppColors {
  AppColors._();

  static const Color ink = Color(0xFF0D1117); // primary background
  static const Color panel = Color(0xFF141B2D); // card / raised surface
  static const Color panelAlt = Color(0xFF1B2440); // hover / secondary surface
  static const Color paper = Color(0xFFF6F4EE); // light contrast section
  static const Color paperPanel = Color(0xFFEDEAE0); // card on paper

  static const Color signal = Color(0xFFFFB454); // warm amber — cursor/accent
  static const Color teal = Color(0xFF5FE1C9); // secondary accent

  static const Color textPrimary = Color(0xFFE7EAF2);
  static const Color textMuted = Color(0xFF8B93A7);
  static const Color textInk = Color(0xFF14181F);
  static const Color textInkMuted = Color(0xFF5B6270);

  static const Color divider = Color(0xFF232C42);
  static const Color dividerOnPaper = Color(0xFFDAD5C7);
}

class AppText {
  AppText._();

  static TextStyle display = GoogleFonts.sora(
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    height: 1.05,
    letterSpacing: -0.5,
  );

  static TextStyle heading = GoogleFonts.sora(
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.15,
    letterSpacing: -0.3,
  );

  static TextStyle body = GoogleFonts.inter(
    fontWeight: FontWeight.w400,
    color: AppColors.textMuted,
    height: 1.6,
  );

  static TextStyle mono = GoogleFonts.jetBrainsMono(
    fontWeight: FontWeight.w500,
    color: AppColors.teal,
    letterSpacing: 0.2,
  );
}

/// Breakpoints for the responsive layout.
class Breakpoints {
  Breakpoints._();
  static const double mobile = 640;
  static const double tablet = 960;
  static const double desktop = 1240;
}

extension ResponsiveContext on BuildContext {
  double get width => MediaQuery.of(this).size.width;
  bool get isMobile => width < Breakpoints.mobile;
  bool get isTablet => width >= Breakpoints.mobile && width < Breakpoints.tablet;
  bool get isDesktop => width >= Breakpoints.tablet;

  /// Horizontal page padding that grows with viewport width.
  double get pagePadding {
    if (isMobile) return 20;
    if (isTablet) return 48;
    return (width - Breakpoints.desktop).clamp(0, 400) / 2 + 96;
  }
}
