/// Theme mode options.
enum ThemeMode {
  light,
  dark,
  system;

  /// Display name for UI (e.g. in a segmented control).
  String get label {
    switch (this) {
      case ThemeMode.light:
        return 'Light';
      case ThemeMode.dark:
        return 'Dark';
      case ThemeMode.system:
        return 'System';
    }
  }
}
