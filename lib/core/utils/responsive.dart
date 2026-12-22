import 'dart:math' as math;

import 'package:flutter/widgets.dart';

enum ScreenSize { mobile, tablet, desktop }

/// Central breakpoints so every layout decision uses the same numbers.
///
/// On desktop the page is built on a "rail" grid: a narrow empty column under
/// the logo, a hairline, then the content.
class Responsive {
  Responsive._();

  static const double mobileMax = 700;
  static const double tabletMax = 1100;
  static const double contentMaxWidth = 1600;

  /// Height of the fixed header; the menu button is a square of this size.
  static const double headerHeight = 80;

  static ScreenSize sizeOf(BuildContext context) =>
      sizeForWidth(MediaQuery.sizeOf(context).width);

  static ScreenSize sizeForWidth(double width) {
    if (width < mobileMax) return ScreenSize.mobile;
    if (width < tabletMax) return ScreenSize.tablet;
    return ScreenSize.desktop;
  }

  static bool isMobile(BuildContext context) =>
      sizeOf(context) == ScreenSize.mobile;

  static bool isDesktop(BuildContext context) =>
      sizeOf(context) == ScreenSize.desktop;

  /// Width of the empty column under the logo (desktop only).
  static double rail(BuildContext context) => isDesktop(context) ? 170 : 0;

  /// Space between the rail (or screen edge) and the content.
  static double gutter(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width < mobileMax) return 16;
    return width < 1300 ? 40 : 80;
  }

  /// Distance from the left screen edge to the content.
  static double contentLeft(BuildContext context) =>
      rail(context) + gutter(context);

  /// Fluid size of section and page headlines (36 on phones, 80 on desktop).
  static double headline(BuildContext context) =>
      (MediaQuery.sizeOf(context).width / 18).clamp(34.0, 80.0);

  /// Vertical spacing between page sections.
  static double sectionSpacing(BuildContext context) =>
      value<double>(context, mobile: 64, tablet: 80, desktop: 100);

  /// Product grid columns for an available width.
  /// Desktop 3–4, tablet 2–3, mobile 1–2.
  static int productColumns(double width) {
    if (width >= 1080) return 4;
    if (width >= 760) return 3;
    if (width >= 520) return 2;
    return 1;
  }

  /// Left indent of running text below a headline.
  static double textIndent(BuildContext context) {
    if (!isDesktop(context)) return 0;
    final width = MediaQuery.sizeOf(context).width -
        contentLeft(context) -
        gutter(context);
    return math.min(width, contentMaxWidth) * 0.2;
  }

  /// Picks a value per screen size.
  static T value<T>(
    BuildContext context, {
    required T mobile,
    required T tablet,
    required T desktop,
  }) {
    switch (sizeOf(context)) {
      case ScreenSize.mobile:
        return mobile;
      case ScreenSize.tablet:
        return tablet;
      case ScreenSize.desktop:
        return desktop;
    }
  }
}
