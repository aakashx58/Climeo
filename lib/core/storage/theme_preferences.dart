import 'package:shared_preferences/shared_preferences.dart';
import 'package:climeo/core/theme/theme_mode.dart';

/// Persists the user's theme mode preference using SharedPreferences.
class ThemePreferences {
  static const _keyThemeMode = 'theme_mode';

  final SharedPreferences _prefs;

  ThemePreferences(this._prefs);

  /// Get the saved theme mode (defaults to system).
  ThemeMode getThemeMode() {
    final String? value = _prefs.getString(_keyThemeMode);
    switch (value) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  /// Save the theme mode preference.
  Future<void> setThemeMode(ThemeMode mode) async {
    final String value;
    switch (mode) {
      case ThemeMode.light:
        value = 'light';
      case ThemeMode.dark:
        value = 'dark';
      case ThemeMode.system:
        value = 'system';
    }
    await _prefs.setString(_keyThemeMode, value);
  }
}
