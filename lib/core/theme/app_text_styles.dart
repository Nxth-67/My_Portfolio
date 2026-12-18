import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// Shared font family names (bundled in `assets/fonts`, no runtime download).
abstract final class AppTextStyles {
  static const String displayFont = 'SpaceGrotesk';
  static const String bodyFont = 'Inter';
}

/// Typography scale for one palette. Headings use Space Grotesk, body text
/// uses Inter. Read it through `context.texts`.
@immutable
class AppTypography extends ThemeExtension<AppTypography> {
  const AppTypography({
    required this.display,
    required this.h1,
    required this.h2,
    required this.h3,
    required this.subtitle,
    required this.body,
    required this.bodyStrong,
    required this.small,
    required this.label,
    required this.eyebrow,
    required this.nav,
    required this.button,
    required this.chip,
    required this.statValue,
  });

  factory AppTypography.fromPalette(AppPalette p) {
    return AppTypography(
      display: TextStyle(
        fontFamily: AppTextStyles.displayFont,
        fontSize: 76,
        height: 1.0,
        fontWeight: FontWeight.w700,
        letterSpacing: -2.5,
        color: p.textPrimary,
      ),
      h1: TextStyle(
        fontFamily: AppTextStyles.displayFont,
        fontSize: 42,
        height: 1.1,
        fontWeight: FontWeight.w700,
        letterSpacing: -1.0,
        color: p.textPrimary,
      ),
      h2: TextStyle(
        fontFamily: AppTextStyles.displayFont,
        fontSize: 28,
        height: 1.15,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.6,
        color: p.textPrimary,
      ),
      h3: TextStyle(
        fontFamily: AppTextStyles.displayFont,
        fontSize: 20,
        height: 1.25,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.2,
        color: p.textPrimary,
      ),
      subtitle: TextStyle(
        fontFamily: AppTextStyles.bodyFont,
        fontSize: 16.5,
        height: 1.65,
        fontWeight: FontWeight.w400,
        color: p.textSecondary,
      ),
      body: TextStyle(
        fontFamily: AppTextStyles.bodyFont,
        fontSize: 15,
        height: 1.65,
        fontWeight: FontWeight.w400,
        color: p.textSecondary,
      ),
      bodyStrong: TextStyle(
        fontFamily: AppTextStyles.bodyFont,
        fontSize: 15,
        height: 1.5,
        fontWeight: FontWeight.w500,
        color: p.textPrimary,
      ),
      small: TextStyle(
        fontFamily: AppTextStyles.bodyFont,
        fontSize: 13,
        height: 1.5,
        fontWeight: FontWeight.w400,
        color: p.textSecondary,
      ),
      label: TextStyle(
        fontFamily: AppTextStyles.bodyFont,
        fontSize: 13,
        height: 1.3,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
        color: p.textPrimary,
      ),
      eyebrow: TextStyle(
        fontFamily: AppTextStyles.bodyFont,
        fontSize: 12,
        height: 1.2,
        fontWeight: FontWeight.w600,
        letterSpacing: 2.2,
        color: p.electricBlueLight,
      ),
      nav: TextStyle(
        fontFamily: AppTextStyles.bodyFont,
        fontSize: 13.5,
        height: 1.2,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.1,
        color: p.textSecondary,
      ),
      button: const TextStyle(
        fontFamily: AppTextStyles.bodyFont,
        fontSize: 14.5,
        height: 1.2,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
      ),
      chip: TextStyle(
        fontFamily: AppTextStyles.bodyFont,
        fontSize: 12.5,
        height: 1.2,
        fontWeight: FontWeight.w500,
        color: p.textPrimary,
      ),
      statValue: TextStyle(
        fontFamily: AppTextStyles.displayFont,
        fontSize: 30,
        height: 1.05,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.6,
        color: p.textPrimary,
      ),
    );
  }

  final TextStyle display;
  final TextStyle h1;
  final TextStyle h2;
  final TextStyle h3;
  final TextStyle subtitle;
  final TextStyle body;
  final TextStyle bodyStrong;
  final TextStyle small;
  final TextStyle label;
  final TextStyle eyebrow;
  final TextStyle nav;
  final TextStyle button;
  final TextStyle chip;
  final TextStyle statValue;

  @override
  AppTypography copyWith() => this;

  @override
  AppTypography lerp(ThemeExtension<AppTypography>? other, double t) {
    if (other is! AppTypography) return this;
    return AppTypography(
      display: TextStyle.lerp(display, other.display, t)!,
      h1: TextStyle.lerp(h1, other.h1, t)!,
      h2: TextStyle.lerp(h2, other.h2, t)!,
      h3: TextStyle.lerp(h3, other.h3, t)!,
      subtitle: TextStyle.lerp(subtitle, other.subtitle, t)!,
      body: TextStyle.lerp(body, other.body, t)!,
      bodyStrong: TextStyle.lerp(bodyStrong, other.bodyStrong, t)!,
      small: TextStyle.lerp(small, other.small, t)!,
      label: TextStyle.lerp(label, other.label, t)!,
      eyebrow: TextStyle.lerp(eyebrow, other.eyebrow, t)!,
      nav: TextStyle.lerp(nav, other.nav, t)!,
      button: TextStyle.lerp(button, other.button, t)!,
      chip: TextStyle.lerp(chip, other.chip, t)!,
      statValue: TextStyle.lerp(statValue, other.statValue, t)!,
    );
  }
}

/// `context.texts` gives widgets the active theme's typography.
extension AppTypographyContext on BuildContext {
  AppTypography get texts =>
      Theme.of(this).extension<AppTypography>() ??
      AppTypography.fromPalette(AppPalettes.dark);
}
