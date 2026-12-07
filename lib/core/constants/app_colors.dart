import 'package:flutter/material.dart';

/// All colors of the app live here. Never write a hex color inside a widget.
class AppColors {
  AppColors._(); // Prevents creating an object of this class.

  // ---------- Light mode ----------
  static const Color primary = Color(0xFF176F59);
  static const Color background = Color(0xFFF5F8F7);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF173B35);
  static const Color textSecondary = Color(0xFF83958F);
  static const Color lightGreen = Color(0xFFE5F2EC);
  static const Color accent = Color(0xFFD97706);
  static const Color accentLight = Color(0xFFFBEBDD);
  static const Color error = Color(0xFFD65A45);
  static const Color errorLight = Color(0xFFFAE6E1);
  static const Color border = Color(0xFFE3ECE8);
  static const Color inactiveTrack = Color(0xFFDCE4E1); // Switch "off" color

  // ---------- Dark mode ----------
  static const Color darkPrimary = Color(0xFF3DB596);
  static const Color darkOnPrimary = Color(0xFF06251D);
  static const Color darkBackground = Color(0xFF0E1816);
  static const Color darkSurface = Color(0xFF16231F);
  static const Color darkTextPrimary = Color(0xFFE8F1EE);
  static const Color darkTextSecondary = Color(0xFF93A8A1);
  static const Color darkLightGreen = Color(0xFF1C3A31);
  static const Color darkAccent = Color(0xFFF59E3B);
  static const Color darkAccentLight = Color(0xFF3A2B18);
  static const Color darkError = Color(0xFFE8806E);
  static const Color darkErrorLight = Color(0xFF3B2220);
  static const Color darkBorder = Color(0xFF25362F);
  static const Color darkInactiveTrack = Color(0xFF2E403A);

  // ---------- Video player (the same in light and dark mode) ----------
  static const Color videoBackground = Color(0xFF0F3B31);
  static const Color videoProgress = Color(0xFF8EDBBF);
}
