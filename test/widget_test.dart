import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_portfolio/app.dart';
import 'package:my_portfolio/core/app_flags.dart';
import 'package:my_portfolio/core/theme/app_colors.dart';
import 'package:my_portfolio/core/theme/theme_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Loads the bundled fonts so text is measured with the same metrics as the
/// real app (the default test font is much wider and causes false overflows).
Future<void> _loadAppFonts() async {
  final FontLoader display = FontLoader('SpaceGrotesk')
    ..addFont(rootBundle.load('assets/fonts/SpaceGrotesk-Medium.ttf'))
    ..addFont(rootBundle.load('assets/fonts/SpaceGrotesk-SemiBold.ttf'))
    ..addFont(rootBundle.load('assets/fonts/SpaceGrotesk-Bold.ttf'));
  final FontLoader body = FontLoader('Inter')
    ..addFont(rootBundle.load('assets/fonts/Inter-Regular.ttf'))
    ..addFont(rootBundle.load('assets/fonts/Inter-Medium.ttf'))
    ..addFont(rootBundle.load('assets/fonts/Inter-SemiBold.ttf'))
    ..addFont(rootBundle.load('assets/fonts/Inter-Bold.ttf'));
  await Future.wait(<Future<void>>[display.load(), body.load()]);
}

void main() {
  setUpAll(_loadAppFonts);

  setUp(() {
    // Disable timers/entrance animations so tests settle immediately.
    AppFlags.animationsEnabled = false;
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  tearDown(() {
    AppFlags.animationsEnabled = true;
  });

  testWidgets('renders every portfolio section', (WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(1440, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const PortfolioApp());
    await tester.pump(const Duration(milliseconds: 100));

    // Navigation + hero content.
    expect(find.text('SOPHANITH YONG'), findsWidgets);
    expect(find.text('Download CV'), findsWidgets);
    expect(
      find.text('Telecommunication & Network Engineering Student'),
      findsWidgets,
    );

    // Core sections are present in the scroll view.
    expect(
      find.text('An aspiring engineer with a practical mindset'),
      findsOneWidget,
    );
    expect(find.text('Education'), findsWidgets);
    expect(find.text('Training & Certifications'), findsWidgets);
    expect(find.text('Technical Skills'), findsWidgets);
    expect(find.text('Work Experience'), findsWidgets);
    expect(find.text('Projects coming soon'), findsOneWidget);
    expect(find.text('AI Engineering Intern'), findsWidgets);
    expect(find.text('Seller and Cashier'), findsWidgets);
    expect(find.text('Successfully passed the probation period'), findsWidgets);

    // No overflow errors on desktop width.
    expect(tester.takeException(), isNull);
  });

  testWidgets('renders without overflow on a narrow mobile width', (
    WidgetTester tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const PortfolioApp());
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Projects coming soon'), findsOneWidget);

    // Scroll through the page to lay out every section at mobile width.
    final Finder scrollable = find.byType(SingleChildScrollView).first;
    for (int i = 0; i < 14; i++) {
      await tester.drag(scrollable, const Offset(0, -600));
      await tester.pump(const Duration(milliseconds: 50));
    }

    expect(tester.takeException(), isNull);
  });

  testWidgets('defaults to dark and switches theme from the nav bar', (
    WidgetTester tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(1440, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final ThemeController controller = ThemeController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(PortfolioApp(themeController: controller));
    await tester.pumpAndSettle();

    BuildContext appContext() => tester.element(find.byType(Scaffold).first);

    // First visit opens in the original dark look.
    expect(controller.mode, ThemeMode.dark);
    expect(Theme.of(appContext()).brightness, Brightness.dark);
    expect(appContext().palette.background, AppPalettes.dark.background);

    // Open the nav-bar switcher and pick Light.
    await tester.tap(find.byTooltip('Appearance: Dark'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Light'));
    await tester.pumpAndSettle();

    expect(controller.mode, ThemeMode.light);
    expect(Theme.of(appContext()).brightness, Brightness.light);
    expect(appContext().palette.background, AppPalettes.light.background);
    expect(find.byTooltip('Appearance: Light'), findsOneWidget);

    // The whole page re-renders in light mode without overflow errors.
    expect(tester.takeException(), isNull);

    // Switch back to Dark through the same control.
    await tester.tap(find.byTooltip('Appearance: Light'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();

    expect(controller.mode, ThemeMode.dark);
    expect(Theme.of(appContext()).brightness, Brightness.dark);
    expect(find.byTooltip('Appearance: Dark'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('mobile drawer exposes the appearance selector', (
    WidgetTester tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final ThemeController controller = ThemeController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(PortfolioApp(themeController: controller));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Open menu'));
    await tester.pumpAndSettle();

    expect(find.text('APPEARANCE'), findsOneWidget);
    expect(find.text('System'), findsOneWidget);

    final Finder lightOption = find.text('Light');
    await tester.ensureVisible(lightOption);
    await tester.pumpAndSettle();
    await tester.tap(lightOption);
    await tester.pumpAndSettle();

    expect(controller.mode, ThemeMode.light);
    expect(
      Theme.of(tester.element(find.byType(Scaffold).first)).brightness,
      Brightness.light,
    );
    expect(tester.takeException(), isNull);

    // Choosing System keeps the selector working and stores the mode.
    final Finder systemOption = find.text('System');
    await tester.ensureVisible(systemOption);
    await tester.pumpAndSettle();
    await tester.tap(systemOption);
    await tester.pumpAndSettle();

    expect(controller.mode, ThemeMode.system);
    expect(tester.takeException(), isNull);
  });

  test('ThemeController remembers the chosen mode', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      ThemeController.storageKey: 'light',
    });

    final ThemeController first = ThemeController();
    addTearDown(first.dispose);
    await first.load();
    expect(first.mode, ThemeMode.light);

    await first.setMode(ThemeMode.system);

    final ThemeController second = ThemeController();
    addTearDown(second.dispose);
    await second.load();
    expect(second.mode, ThemeMode.system);

    // Unknown stored values fall back to the default dark theme.
    SharedPreferences.setMockInitialValues(<String, Object>{
      ThemeController.storageKey: 'nonsense',
    });
    final ThemeController third = ThemeController();
    addTearDown(third.dispose);
    await third.load();
    expect(third.mode, ThemeMode.dark);
  });
}
