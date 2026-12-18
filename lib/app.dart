import 'package:material_ui/material_ui.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_controller.dart';

/// Root widget of the portfolio application.
class PortfolioApp extends StatefulWidget {
  const PortfolioApp({super.key, this.themeController});

  /// Optional externally-created controller (used by `main` so the saved theme
  /// is applied before the first frame). Tests can leave it null.
  final ThemeController? themeController;

  @override
  State<PortfolioApp> createState() => _PortfolioAppState();
}

class _PortfolioAppState extends State<PortfolioApp> {
  late final ThemeController _controller;
  late final bool _ownsController;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.themeController == null;
    _controller = widget.themeController ?? ThemeController();
    if (_ownsController) {
      _controller.load();
    }
  }

  @override
  void dispose() {
    if (_ownsController) _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _controller,
      builder: (BuildContext context, Widget? _) {
        return MaterialApp.router(
          title: 'YSN | Portfolio',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: _controller.mode,
          themeAnimationDuration: const Duration(milliseconds: 250),
          themeAnimationCurve: Curves.easeOutCubic,
          routerConfig: appRouter,
          builder: (BuildContext context, Widget? child) {
            return ThemeScope(
              controller: _controller,
              child: child ?? const SizedBox.shrink(),
            );
          },
        );
      },
    );
  }
}
