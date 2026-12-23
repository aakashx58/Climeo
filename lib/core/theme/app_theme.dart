import 'package:climeo/core/constants/app_colors.dart';
import 'package:climeo/core/theme/theme_mode.dart';
import 'package:flutter/cupertino.dart';

/// Centralized theme configuration for Climeo.
/// Uses Cupertino dynamic colors that adapt to light/dark automatically.
class AppTheme {
  AppTheme._();

  /// Returns CupertinoThemeData for the given [ThemeMode].
  ///
  /// For [ThemeMode.system] the brightness is left null so CupertinoApp
  /// follows the platform appearance; the brand color then falls back to
  /// the light variant (individual widgets resolve per-context anyway).
  static CupertinoThemeData themeData(ThemeMode mode) {
    final Brightness? brightness = switch (mode) {
      ThemeMode.system => null,
      ThemeMode.dark => Brightness.dark,
      ThemeMode.light => Brightness.light,
    };

    return CupertinoThemeData(
      brightness: brightness,
      primaryColor: AppColor.ofBrightness(brightness ?? Brightness.light).brand,
      textTheme: const CupertinoTextThemeData(
        textStyle: TextStyle(
          fontFamily: '.SF Pro Text',
          fontSize: 16,
        ),
      ),
    );
  }
}
