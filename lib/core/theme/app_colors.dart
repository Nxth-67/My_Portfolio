import 'package:material_ui/material_ui.dart';

/// Colour palette for a single brightness (light or dark).
///
/// Every widget reads its colours from the active palette through
/// `context.palette`, so switching themes recolours the whole page
/// consistently instead of just changing the background.
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.brightness,
    required this.background,
    required this.backgroundAlt,
    required this.surface,
    required this.surfaceHigh,
    required this.surfaceHover,
    required this.border,
    required this.borderStrong,
    required this.electricBlue,
    required this.electricBlueLight,
    required this.cyan,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.success,
    required this.onAccent,
    required this.shadow,
    required this.gridLine,
    required this.heroGlowPrimary,
    required this.heroGlowCyan,
    required this.heroRing,
    required this.heroRingFaint,
    required this.profileOverlay,
    required this.accentGradient,
    required this.cardGradient,
    required this.backgroundGradient,
    required this.ctaGradient,
    required this.cardShadow,
  });

  final Brightness brightness;

  // Backgrounds
  final Color background;
  final Color backgroundAlt;
  final Color surface;
  final Color surfaceHigh;
  final Color surfaceHover;

  // Lines & borders
  final Color border;
  final Color borderStrong;

  // Brand accents
  final Color electricBlue;
  final Color electricBlueLight;
  final Color cyan;

  // Text
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;

  // Semantic
  final Color success;

  /// Text/icon colour placed on top of the blue accent gradient.
  final Color onAccent;

  /// Base colour for soft drop shadows.
  final Color shadow;

  // Hero decoration
  final Color gridLine;
  final Color heroGlowPrimary;
  final Color heroGlowCyan;
  final Color heroRing;
  final Color heroRingFaint;

  /// Fixed dark fade used over the profile photo (kept dark in both themes).
  final Color profileOverlay;

  // Gradients
  final LinearGradient accentGradient;
  final LinearGradient cardGradient;
  final LinearGradient backgroundGradient;
  final LinearGradient ctaGradient;

  /// Default elevation for cards (empty in dark mode, soft shadow in light).
  final List<BoxShadow> cardShadow;

  bool get isLight => brightness == Brightness.light;

  @override
  AppPalette copyWith() => this;

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;

    Color c(Color a, Color b) => Color.lerp(a, b, t)!;

    return AppPalette(
      brightness: t < 0.5 ? brightness : other.brightness,
      background: c(background, other.background),
      backgroundAlt: c(backgroundAlt, other.backgroundAlt),
      surface: c(surface, other.surface),
      surfaceHigh: c(surfaceHigh, other.surfaceHigh),
      surfaceHover: c(surfaceHover, other.surfaceHover),
      border: c(border, other.border),
      borderStrong: c(borderStrong, other.borderStrong),
      electricBlue: c(electricBlue, other.electricBlue),
      electricBlueLight: c(electricBlueLight, other.electricBlueLight),
      cyan: c(cyan, other.cyan),
      textPrimary: c(textPrimary, other.textPrimary),
      textSecondary: c(textSecondary, other.textSecondary),
      textMuted: c(textMuted, other.textMuted),
      success: c(success, other.success),
      onAccent: c(onAccent, other.onAccent),
      shadow: c(shadow, other.shadow),
      gridLine: c(gridLine, other.gridLine),
      heroGlowPrimary: c(heroGlowPrimary, other.heroGlowPrimary),
      heroGlowCyan: c(heroGlowCyan, other.heroGlowCyan),
      heroRing: c(heroRing, other.heroRing),
      heroRingFaint: c(heroRingFaint, other.heroRingFaint),
      profileOverlay: c(profileOverlay, other.profileOverlay),
      accentGradient: LinearGradient.lerp(accentGradient, other.accentGradient, t)!,
      cardGradient: LinearGradient.lerp(cardGradient, other.cardGradient, t)!,
      backgroundGradient:
          LinearGradient.lerp(backgroundGradient, other.backgroundGradient, t)!,
      ctaGradient: LinearGradient.lerp(ctaGradient, other.ctaGradient, t)!,
      cardShadow: t < 0.5 ? cardShadow : other.cardShadow,
    );
  }
}

/// The two palettes used by the app.
abstract final class AppPalettes {
  static const AppPalette dark = AppPalette(
    brightness: Brightness.dark,
    background: Color(0xFF060B16),
    backgroundAlt: Color(0xFF091120),
    surface: Color(0xFF0D1830),
    surfaceHigh: Color(0xFF132241),
    surfaceHover: Color(0xFF172B50),
    border: Color(0xFF1C2D4D),
    borderStrong: Color(0xFF2E4B80),
    electricBlue: Color(0xFF2F81F7),
    electricBlueLight: Color(0xFF6AAEFF),
    cyan: Color(0xFF22D3EE),
    textPrimary: Color(0xFFF2F6FC),
    textSecondary: Color(0xFF9FB0CB),
    textMuted: Color(0xFF6B7F9F),
    success: Color(0xFF34D399),
    onAccent: Color(0xFF061224),
    shadow: Color(0xFF000000),
    gridLine: Color(0x09FFFFFF),
    heroGlowPrimary: Color(0x382F81F7),
    heroGlowCyan: Color(0x1A22D3EE),
    heroRing: Color(0x1A6AAEFF),
    heroRingFaint: Color(0x0E6AAEFF),
    profileOverlay: Color(0xFF060B16),
    accentGradient: LinearGradient(
      colors: <Color>[Color(0xFF3B8BFF), Color(0xFF22D3EE)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    cardGradient: LinearGradient(
      colors: <Color>[Color(0xFF0F1C37), Color(0xFF0B1529)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    backgroundGradient: LinearGradient(
      colors: <Color>[Color(0xFF081124), Color(0xFF060B16)],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    ),
    ctaGradient: LinearGradient(
      colors: <Color>[Color(0xFF11274F), Color(0xFF0B1A36)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    cardShadow: <BoxShadow>[],
  );

  static const AppPalette light = AppPalette(
    brightness: Brightness.light,
    background: Color(0xFFF6F8FC),
    backgroundAlt: Color(0xFFEDF3FA),
    surface: Color(0xFFFFFFFF),
    surfaceHigh: Color(0xFFE8F0FA),
    surfaceHover: Color(0xFFDCE8F8),
    border: Color(0xFFD5E0EF),
    borderStrong: Color(0xFFAFC3DC),
    electricBlue: Color(0xFF2563EB),
    electricBlueLight: Color(0xFF175CD3),
    cyan: Color(0xFF0E7490),
    textPrimary: Color(0xFF0B1B33),
    textSecondary: Color(0xFF475569),
    textMuted: Color(0xFF64748B),
    success: Color(0xFF0F7B55),
    onAccent: Color(0xFF061224),
    shadow: Color(0xFF17325B),
    gridLine: Color(0x0C0B1B33),
    heroGlowPrimary: Color(0x212563EB),
    heroGlowCyan: Color(0x1722D3EE),
    heroRing: Color(0x242563EB),
    heroRingFaint: Color(0x122563EB),
    profileOverlay: Color(0xFF060B16),
    accentGradient: LinearGradient(
      colors: <Color>[Color(0xFF3B8BFF), Color(0xFF22D3EE)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    cardGradient: LinearGradient(
      colors: <Color>[Color(0xFFFFFFFF), Color(0xFFF3F7FD)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    backgroundGradient: LinearGradient(
      colors: <Color>[Color(0xFFEFF5FF), Color(0xFFF8FAFD)],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    ),
    ctaGradient: LinearGradient(
      colors: <Color>[Color(0xFFFFFFFF), Color(0xFFE6F0FF)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    cardShadow: <BoxShadow>[
      BoxShadow(
        color: Color(0x141A355F),
        blurRadius: 20,
        offset: Offset(0, 8),
      ),
    ],
  );
}

/// `context.palette` gives widgets the active theme's colours.
extension AppPaletteContext on BuildContext {
  AppPalette get palette =>
      Theme.of(this).extension<AppPalette>() ?? AppPalettes.dark;
}
