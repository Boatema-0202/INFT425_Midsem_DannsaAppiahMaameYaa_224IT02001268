import 'package:flutter/material.dart';

/// Centralised spacing & padding tokens reused across multiple screens.
class AppConstants {
  AppConstants._();

  // ---- Spacing (vertical SizedBox heights) ----
  static const double spacingXS = 4;
  static const double spacingSM = 8;
  static const double spacingMD = 12;
  static const double spacingLG = 16;
  static const double spacingXL = 24;

  // ---- Screen-level body padding ----
  static const EdgeInsets screenPadding = EdgeInsets.all(spacingLG);

  // ---- Card styling ----
  static const double cardElevation = 2;
  static final ShapeBorder cardShape =
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(12));
}
