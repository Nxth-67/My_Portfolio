import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Holds the visitor's theme choice and remembers it between visits.
///
/// Supported modes: light, dark, and system (follow the device setting).
/// Dark is the default so the site opens with its original premium look.
class ThemeController extends ChangeNotifier {
  ThemeController({ThemeMode initialMode = ThemeMode.dark})
    : _mode = initialMode;

  static const String storageKey = 'ysn_theme_mode';

  ThemeMode _mode;
  ThemeMode get mode => _mode;

  bool _loadStarted = false;
  bool _disposed = false;

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  /// Reads the saved mode (safe to call more than once).
  Future<void> load() async {
    if (_loadStarted) return;
    _loadStarted = true;

    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      if (_disposed) return;
      final ThemeMode? saved = _parse(prefs.getString(storageKey));
      if (saved != null && saved != _mode) {
        _mode = saved;
        notifyListeners();
      }
    } catch (_) {
      // Persistence is a nice-to-have; never block the app because of it.
    }
  }

  Future<void> setMode(ThemeMode mode) async {
    if (_disposed || mode == _mode) return;
    _mode = mode;
    notifyListeners();

    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString(storageKey, mode.name);
    } catch (_) {
      // Ignore storage failures (private mode, blocked storage, etc.).
    }
  }

  static ThemeMode? _parse(String? value) {
    return switch (value) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      'system' => ThemeMode.system,
      _ => null,
    };
  }
}

/// Makes the [ThemeController] available to the navigation bar and drawer.
class ThemeScope extends InheritedNotifier<ThemeController> {
  const ThemeScope({
    super.key,
    required ThemeController controller,
    required super.child,
  }) : super(notifier: controller);

  static ThemeController of(BuildContext context) {
    final ThemeScope? scope = context
        .dependOnInheritedWidgetOfExactType<ThemeScope>();
    assert(scope != null, 'No ThemeScope found in the widget tree.');
    return scope!.notifier!;
  }
}

/// Human-readable label for a [ThemeMode].
String themeModeLabel(ThemeMode mode) {
  return switch (mode) {
    ThemeMode.light => 'Light',
    ThemeMode.dark => 'Dark',
    ThemeMode.system => 'System',
  };
}

/// Icon that represents a [ThemeMode] in the switcher.
IconData themeModeIcon(ThemeMode mode) {
  return switch (mode) {
    ThemeMode.light => Icons.light_mode_outlined,
    ThemeMode.dark => Icons.dark_mode_outlined,
    ThemeMode.system => Icons.brightness_auto_outlined,
  };
}
