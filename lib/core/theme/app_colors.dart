import 'package:material_ui/material_ui.dart';

/// App-wide color tokens (from the FitFlow Figma file).
abstract final class AppColors {
  static const Color primary = Color(0xFF2563EB);
  static const Color primaryDark = Color(0xFF004AC6);

  static const Color white = Color(0xFFFFFFFF);
  static const Color white60 = Color(0x99FFFFFF);
  static const Color white40 = Color(0x66FFFFFF);
  static const Color white30 = Color(0x4DFFFFFF);

  static const Color background = Color(0xFFF9F9F9);
  static const Color topBar = Color(0xFFFBFBFB);
  static const Color iconTile = Color(0xFFF8FAFC);
  static const Color surfaceMuted = Color(0xFFF3F3F3);

  static const Color textPrimary = Color(0xFF1A1C1C);
  static const Color textSecondary = Color(0xFF434655);
  static const Color textMuted = Color(0xFF737686);
  static const Color textMuted70 = Color(0xB3737686);
  static const Color textMuted50 = Color(0x80737686);
  static const Color textMuted30 = Color(0x4D737686);

  static const Color outline30 = Color(0x4DC3C6D7);
  static const Color outline20 = Color(0x33C3C6D7);
  static const Color outline = Color(0xFFC3C6D7);
  static const Color outlineLight = Color(0xFFF2F2F7);

  static const Color slate400 = Color(0xFF94A3B8);
  static const Color slate500 = Color(0xFF64748B);

  static const Color white80 = Color(0xCCFFFFFF);
  static const Color white0 = Color(0x00FFFFFF);

  /// Background glows, with the Figma layer opacity baked in.
  static const Color glowBlue = Color(0x33DBE1FF);
  static const Color glowGreen = Color(0x1A6FFBBE);

  static const Color logoShadow = Color(0x1A000000);
  static const Color shadow5 = Color(0x0D000000);
  static const Color shadow10 = Color(0x1A000000);
}
