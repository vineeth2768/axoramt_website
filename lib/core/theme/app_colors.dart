import 'package:flutter/material.dart';

/// Palette extracted from the AXORA logo:
/// - Graphite steel of the "AXORA" wordmark   (~#353C47)
/// - Copper of the gear half and tagline       (~#A1643A, highlights #C47A3D)
/// - Brushed silver of the left gear half      (~#B9BBBD)
class AppColors {
  AppColors._();

  // Primary – graphite steel.
  static const Color steel = Color(0xFF353C47);
  static const Color steelDark = Color(0xFF1F242B);
  static const Color steelDeep = Color(0xFF15191E);

  // Secondary – copper (darkened for 4.8:1 contrast with white text).
  static const Color copper = Color(0xFFA85F2C);
  static const Color copperDark = Color(0xFF8C4E23);
  static const Color copperBright = Color(0xFFC47A3D);

  /// Copper tint readable on steel.
  static const Color copperLight = Color(0xFFE9A56D);

  // Accent – brushed silver.
  static const Color silver = Color(0xFFB9BBBD);

  // Neutrals.
  static const Color white = Color(0xFFFFFFFF);
  static const Color surface = Color(0xFFF4F5F6);
  static const Color surfaceAlt = Color(0xFFEDEEF0);
  static const Color border = Color(0xFFE1E3E6);

  /// Hairlines of the page grid (header, rail, menu columns).
  static const Color line = Color(0xFFD5D7DA);
  static const Color railLine = Color(0x59A0A5AC);
  static const Color text = Color(0xFF1F242B);
  static const Color textMuted = Color(0xFF5E6570);
  static const Color textOnDark = Color(0xFFE9EBEE);
  static const Color textOnDarkMuted = Color(0xFFA9AFB8);

  // Status.
  static const Color success = Color(0xFF2E7D4F);
  static const Color warning = Color(0xFFB7791F);
  static const Color error = Color(0xFFB3261E);

  /// Official WhatsApp brand green – used only for WhatsApp actions.
  static const Color whatsApp = Color(0xFF25D366);
  static const Color whatsAppDark = Color(0xFF128C7E);
}
