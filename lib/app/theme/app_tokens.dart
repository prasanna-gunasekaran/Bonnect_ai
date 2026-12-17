import 'package:flutter/material.dart';

/// Design tokens for BConnect AI.
/// Ensures consistent spacing, shapes, and accessible colour pairings.
abstract final class AppColors {
  static const Color primaryTeal = Color(0xFF087F8C);
  static const Color darkTeal = Color(0xFF07575B);
  static const Color lightTeal = Color(0xFFE6F5F4);
  static const Color background = Color(0xFFF7FAFC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color primaryText = Color(0xFF1E293B);
  static const Color secondaryText = Color(0xFF475569);
  static const Color success = Color(0xFF16A34A);
  static const Color successDark = Color(0xFF166534);
  static const Color successLight = Color(0xFFDCFCE7);
  static const Color warning = Color(0xFFD97706);
  static const Color warningDark = Color(0xFF92400E);
  static const Color warningLight = Color(0xFFFEF3C7);
  static const Color error = Color(0xFFDC2626);
  static const Color errorDark = Color(0xFF991B1B);
  static const Color errorLight = Color(0xFFFEE2E2);
  static const Color border = Color(0xFFE2E8F0);
  static const Color neutralLight = Color(0xFFF1F5F9);
}

abstract final class AppSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;

  static const double minTouchTarget = 48.0;
  static const double guidedButtonHeight = 56.0;
  static const double standardButtonHeight = 48.0;
  static const double maxContentWidth = 1120.0;
  static const double narrowContentWidth = 680.0;
}

abstract final class AppRadii {
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 24.0;

  static const BorderRadius cardRadius = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius buttonRadius = BorderRadius.all(
    Radius.circular(md),
  );
  static const BorderRadius chipRadius = BorderRadius.all(Radius.circular(sm));
}
