/// Global switches used to keep the app testable.
abstract final class AppFlags {
  /// When false, entrance/typewriter animations render their final state
  /// immediately. Widget tests set this to false to avoid pending timers.
  static bool animationsEnabled = true;
}
