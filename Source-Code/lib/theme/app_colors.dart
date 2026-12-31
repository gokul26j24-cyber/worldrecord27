import 'package:material_ui/material_ui.dart';

/// Centralized color palette for Freedia using blue, white, and light grey.
abstract final class AppColors {
  // Primary Blues
  static const Color primary = Color(0xFF2563EB);
  static const Color primaryDark = Color(0xFF1D4ED8);
  static const Color primaryNavy = Color(0xFF1E3A8A);
  static const Color primarySoft = Color(0xFFEFF6FF);
  static const Color primaryLight = Color(0xFFDBEAFE);
  static const Color accentSky = Color(0xFF3B82F6);

  // Neutrals (Light mode)
  static const Color white = Color(0xFFFFFFFF);
  static const Color background = Color(0xFFF3F5F9);
  static const Color surfaceAlt = Color(0xFFF8FAFC);
  static const Color border = Color(0xFFE5E7EB);
  static const Color textPrimary = Color(0xFF111827);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textMuted = Color(0xFF9CA3AF);

  // Neutrals (Dark mode)
  static const Color darkBackground = Color(0xFF0F172A);
  static const Color darkSurface = Color(0xFF1E293B);
  static const Color darkBorder = Color(0xFF334155);
  static const Color darkTextPrimary = Color(0xFFF8FAFC);
  static const Color darkTextSecondary = Color(0xFF94A3B8);
}
