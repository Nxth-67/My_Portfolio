import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../screens/home_screen.dart';

/// The app currently exposes a single scrolling page. Flutter Web uses hash
/// URLs by default (`/#/`), which work on GitHub Pages without any server
/// rewrite rules. More routes (for example project detail pages) can be added
/// to this list later.
final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      name: 'home',
      builder: (BuildContext context, GoRouterState state) =>
          const HomeScreen(),
    ),
  ],
);
