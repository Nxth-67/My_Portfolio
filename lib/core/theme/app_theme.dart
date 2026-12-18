import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_text_styles.dart';

/// Application-wide Material 3 themes built from an [AppPalette].
abstract final class AppTheme {
  static ThemeData get dark => fromPalette(AppPalettes.dark);

  static ThemeData get light => fromPalette(AppPalettes.light);

  static ThemeData fromPalette(AppPalette p) {
    final AppTypography typography = AppTypography.fromPalette(p);

    final ColorScheme colorScheme =
        ColorScheme.fromSeed(
          seedColor: p.electricBlue,
          brightness: p.brightness,
        ).copyWith(
          primary: p.electricBlue,
          onPrimary: Colors.white,
          secondary: p.cyan,
          onSecondary: p.background,
          surface: p.surface,
          onSurface: p.textPrimary,
          onSurfaceVariant: p.textSecondary,
          outline: p.border,
          outlineVariant: p.border,
        );

    const RoundedRectangleBorder buttonShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(12)),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: p.brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: p.background,
      canvasColor: p.background,
      fontFamily: AppTextStyles.bodyFont,
      dividerColor: p.border,
      dividerTheme: DividerThemeData(
        color: p.border,
        thickness: 1,
        space: 1,
      ),
      extensions: <ThemeExtension<dynamic>>[p, typography],
      textTheme: TextTheme(
        bodyLarge: typography.body,
        bodyMedium: typography.body,
        bodySmall: typography.small,
        titleLarge: typography.h2,
        titleMedium: typography.h3,
        labelLarge: typography.button,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: p.electricBlue,
          foregroundColor: Colors.white,
          disabledBackgroundColor: p.surfaceHigh,
          disabledForegroundColor: p.textMuted,
          textStyle: typography.button,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
          minimumSize: const Size(0, 48),
          shape: buttonShape,
          elevation: 0,
          surfaceTintColor: Colors.transparent,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: p.textPrimary,
          textStyle: typography.button,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
          minimumSize: const Size(0, 48),
          shape: buttonShape,
          side: BorderSide(color: p.borderStrong),
          surfaceTintColor: Colors.transparent,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: p.electricBlueLight,
          textStyle: typography.button,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          minimumSize: const Size(0, 44),
          shape: buttonShape,
          surfaceTintColor: Colors.transparent,
        ),
      ),
      iconTheme: IconThemeData(color: p.textSecondary, size: 20),
      scrollbarTheme: ScrollbarThemeData(
        thickness: WidgetStateProperty.all(7),
        radius: const Radius.circular(8),
        thumbColor: WidgetStateProperty.resolveWith(
          (Set<WidgetState> states) => states.contains(WidgetState.dragged)
              ? p.electricBlue
              : p.borderStrong,
        ),
        crossAxisMargin: 2,
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: p.surfaceHigh,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: p.borderStrong),
        ),
        textStyle: typography.small.copyWith(
          color: p.textPrimary,
          fontSize: 12,
        ),
        waitDuration: const Duration(milliseconds: 400),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: p.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 12,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: p.borderStrong),
        ),
        textStyle: typography.small.copyWith(color: p.textPrimary),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: p.surfaceHigh,
        contentTextStyle: typography.small.copyWith(color: p.textPrimary),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: p.borderStrong),
        ),
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: p.electricBlue,
        selectionColor: p.electricBlue.withValues(alpha: 0.35),
        selectionHandleColor: p.electricBlue,
      ),
      drawerTheme: DrawerThemeData(
        backgroundColor: p.backgroundAlt,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.horizontal(left: Radius.circular(24)),
        ),
      ),
    );
  }
}
