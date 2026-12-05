import 'package:flutter/material.dart';

/// Restrained three-color palette shared across every screen in the app.
///
/// Keeping colors in one file ensures visual consistency and lets students
/// re-theme the whole app by changing values in a single place.
class AppColors {
  AppColors._(); // Private constructor: this class only holds static constants.

  /// Color 1 (Primary Accent): used for main action buttons and math operators.
  static const Color primaryBlue = Color(0xFF2563EB);

  /// Color 2 (Light Neutral): used for screen backgrounds and light surfaces.
  static const Color lightBackground = Color(0xFFF3F4F6);

  /// Color 3 (Dark Neutral): used for readable text, headings, and borders.
  static const Color darkText = Color(0xFF1E293B);

  /// Pure white used for card containers and text on dark/blue buttons.
  static const Color white = Color(0xFFFFFFFF);
}
