import 'package:flutter/widgets.dart';

enum ScreenSize { mobile, tablet, desktop }

/// Central breakpoints so every layout decision uses the same numbers.
class Responsive {
  Responsive._();

  static const double mobileMax = 700;
  static const double tabletMax = 1100;
  static const double contentMaxWidth = 1320;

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

  /// Horizontal page padding.
  static double gutter(BuildContext context) {
    switch (sizeOf(context)) {
      case ScreenSize.mobile:
        return 20;
      case ScreenSize.tablet:
        return 40;
      case ScreenSize.desktop:
        return 64;
    }
  }

  /// Vertical spacing between page sections.
  static double sectionSpacing(BuildContext context) {
    switch (sizeOf(context)) {
      case ScreenSize.mobile:
        return 64;
      case ScreenSize.tablet:
        return 88;
      case ScreenSize.desktop:
        return 120;
    }
  }

  /// Product grid columns for an available width.
  /// Desktop 3–4, tablet 2–3, mobile 1–2.
  static int productColumns(double width) {
    if (width >= 1180) return 4;
    if (width >= 860) return 3;
    if (width >= 520) return 2;
    return 1;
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
