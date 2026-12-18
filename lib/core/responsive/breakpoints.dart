import 'package:material_ui/material_ui.dart';

/// Layout breakpoints shared across the app.
abstract final class Breakpoints {
  static const double mobile = 640;
  static const double tablet = 1024;
  static const double wide = 1240;
}

/// Convenience helpers that read the current window width.
extension ResponsiveContext on BuildContext {
  Size get screenSize => MediaQuery.sizeOf(this);

  double get screenWidth => screenSize.width;

  bool get isMobileWidth => screenWidth < Breakpoints.mobile;

  bool get isTabletWidth =>
      screenWidth >= Breakpoints.mobile && screenWidth < Breakpoints.tablet;

  bool get isDesktopWidth => screenWidth >= Breakpoints.tablet;
}

/// Small helpers for picking responsive values.
abstract final class Responsive {
  static T value<T>(
    BuildContext context, {
    required T mobile,
    T? tablet,
    required T desktop,
  }) {
    final double width = MediaQuery.sizeOf(context).width;
    if (width < Breakpoints.mobile) return mobile;
    if (width < Breakpoints.tablet) return tablet ?? mobile;
    return desktop;
  }
}
