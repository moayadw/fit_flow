import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// App-wide text styles. Splash uses Lexend; auth uses Plus Jakarta Sans
/// and Inter, as in the Figma file.
abstract final class AppTextStyles {
  // Splash
  static TextStyle get splashTitle => GoogleFonts.lexend(
    fontSize: 48,
    height: 1,
    fontWeight: FontWeight.w700,
    letterSpacing: -1.2,
    color: AppColors.white,
  );

  static TextStyle get splashTagline => GoogleFonts.lexend(
    fontSize: 14,
    height: 20 / 14,
    fontWeight: FontWeight.w300,
    letterSpacing: 2.8,
    color: AppColors.white60,
  );

  static TextStyle get poweredByLabel => GoogleFonts.lexend(
    fontSize: 10,
    height: 1.5,
    fontWeight: FontWeight.w500,
    letterSpacing: 1,
    color: AppColors.white40,
  );

  static TextStyle get poweredByBrand => GoogleFonts.lexend(
    fontSize: 12,
    height: 16 / 12,
    fontWeight: FontWeight.w600,
    color: AppColors.white40,
  );

  // Auth
  static TextStyle get authTitle => GoogleFonts.plusJakartaSans(
    fontSize: 34,
    height: 41 / 34,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.68,
    color: AppColors.textPrimary,
  );

  static TextStyle get authSubtitle => GoogleFonts.inter(
    fontSize: 17,
    height: 24 / 17,
    color: AppColors.textSecondary,
  );

  static TextStyle get fieldLabel => GoogleFonts.inter(
    fontSize: 12,
    height: 16 / 12,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.6,
    color: AppColors.textSecondary,
  );

  static TextStyle get fieldLink =>
      fieldLabel.copyWith(color: AppColors.primaryDark);

  static TextStyle get fieldInput => GoogleFonts.plusJakartaSans(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  static TextStyle get fieldHint =>
      fieldInput.copyWith(color: AppColors.textMuted50);

  static TextStyle get buttonPrimary => GoogleFonts.plusJakartaSans(
    fontSize: 18,
    height: 24 / 18,
    fontWeight: FontWeight.w700,
    color: AppColors.white,
  );

  static TextStyle get buttonSecondary =>
      buttonPrimary.copyWith(color: AppColors.textPrimary);

  static TextStyle get dividerLabel =>
      fieldLabel.copyWith(color: AppColors.textMuted70);

  static TextStyle get footerPrompt => GoogleFonts.inter(
    fontSize: 15,
    height: 20 / 15,
    color: AppColors.textSecondary,
  );

  static TextStyle get footerAction =>
      buttonPrimary.copyWith(color: AppColors.primaryDark);

  static TextStyle get legalLink =>
      fieldLabel.copyWith(color: AppColors.textMuted);

  static TextStyle get legalSeparator =>
      footerPrompt.copyWith(color: AppColors.textMuted30);

  // Onboarding
  static TextStyle get topBarTitle => GoogleFonts.plusJakartaSans(
    fontSize: 20,
    height: 28 / 20,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
    color: AppColors.primary,
  );

  static TextStyle get pageTitle => GoogleFonts.plusJakartaSans(
    fontSize: 34,
    height: 42.5 / 34,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.85,
    color: AppColors.textPrimary,
  );

  static TextStyle get pageSubtitle => GoogleFonts.inter(
    fontSize: 15,
    height: 22.5 / 15,
    color: AppColors.textSecondary,
  );

  static TextStyle get sectionTitle => GoogleFonts.plusJakartaSans(
    fontSize: 18,
    height: 28 / 18,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.45,
    color: AppColors.textPrimary,
  );

  static TextStyle get optionTitle => GoogleFonts.plusJakartaSans(
    fontSize: 16,
    height: 24 / 16,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  static TextStyle get optionSubtitle => GoogleFonts.inter(
    fontSize: 13,
    height: 19.5 / 13,
    color: AppColors.textSecondary,
  );

  static TextStyle get segmentLabel => GoogleFonts.inter(
    fontSize: 13,
    height: 19.5 / 13,
    fontWeight: FontWeight.w600,
    color: AppColors.slate400,
  );

  static TextStyle get segmentLabelSelected =>
      segmentLabel.copyWith(color: AppColors.white);

  static TextStyle get overline => GoogleFonts.inter(
    fontSize: 10,
    height: 1.5,
    fontWeight: FontWeight.w600,
    letterSpacing: 1,
    color: AppColors.slate400,
  );

  static TextStyle get badgeLabel =>
      overline.copyWith(color: AppColors.primary);

  static TextStyle get imageCaption => GoogleFonts.inter(
    fontSize: 11,
    height: 16.5 / 11,
    fontWeight: FontWeight.w500,
    color: AppColors.slate500,
  );

  static TextStyle get buttonPill => GoogleFonts.inter(
    fontSize: 17,
    height: 25.5 / 17,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
  );
}
