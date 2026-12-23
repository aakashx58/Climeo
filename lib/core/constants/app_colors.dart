import 'package:flutter/cupertino.dart';

/// Brightness of the ambient Cupertino theme, falling back to the platform.
Brightness themeBrightnessOf(BuildContext context) =>
    CupertinoTheme.of(context).brightness ??
    MediaQuery.platformBrightnessOf(context);

/// Base palette: every token is a single color field.
///
/// Fields are assigned by the concrete palettes ([AquaPalate.light] /
/// [AquaPalate.dark]), and widgets resolve the right one via:
/// ```dart
/// AppColor.of(context).brand
/// ```
class AppColor {
  AppColor();

  // --- Brand ---
  late Color brand;

  // --- Surfaces & text ---
  late Color background;
  late Color surface;
  late Color surfaceSecondary;
  late Color onSurface;
  late Color onSurfaceVariant;
  late Color border;

  // --- Semantic ---
  late Color success;
  late Color warning;
  late Color error;

  // --- Weather condition colors ---
  late Color weatherClear;
  late Color weatherPartlyCloudy;
  late Color weatherCloudy;
  late Color weatherRain;
  late Color weatherSnow;
  late Color weatherStorm;
  late Color weatherFog;

  // --- Palette resolution ---
  static final AppColor _light = AquaPalate.light();
  static final AppColor _dark = AquaPalate.dark();

  /// Palette matching the current context's brightness.
  static AppColor of(BuildContext context) =>
      ofBrightness(themeBrightnessOf(context));

  /// Palette for an explicit brightness.
  static AppColor ofBrightness(Brightness brightness) =>
      brightness == Brightness.dark ? _dark : _light;

  /// Weather condition color for an Open-Meteo weather code.
  Color weatherColor(int weatherCode) {
    switch (weatherCode) {
      case 0: // Clear
        return weatherClear;
      case 1: // Mainly clear
      case 2: // Partly cloudy
        return weatherPartlyCloudy;
      case 3: // Overcast
        return weatherCloudy;
      case 45:
      case 48: // Fog
        return weatherFog;
      case 51:
      case 53:
      case 55:
      case 56:
      case 57: // Drizzle / freezing drizzle
      case 61:
      case 63:
      case 65:
      case 66:
      case 67: // Rain / freezing rain
      case 80:
      case 81:
      case 82: // Rain showers
        return weatherRain;
      case 71:
      case 73:
      case 75:
      case 77:
      case 85:
      case 86: // Snow
        return weatherSnow;
      case 95:
      case 96:
      case 99: // Thunderstorm
        return weatherStorm;
      default:
        return weatherCloudy;
    }
  }
}

/// Climeo's palette: sky-blue brand over slate neutrals.
class AquaPalate extends AppColor {
  AquaPalate.light() : super() {
    // Brand
    brand = const Color(0xFF0EA5E9);

    // Surfaces & text
    background = const Color(0xFFF8FAFC);
    surface = const Color(0xFFFFFFFF);
    surfaceSecondary = const Color(0xFFF1F5F9);
    onSurface = const Color(0xFF0F172A);
    onSurfaceVariant = const Color(0xFF64748B);
    border = const Color(0xFFE2E8F0);

    // Semantic
    success = const Color(0xFF10B981);
    warning = const Color(0xFFF59E0B);
    error = const Color(0xFFEF4444);

    // Weather
    weatherClear = const Color(0xFFFBBF24);
    weatherPartlyCloudy = const Color(0xFF94A3B8);
    weatherCloudy = const Color(0xFF64748B);
    weatherRain = const Color(0xFF3B82F6);
    weatherSnow = const Color(0xFFBFDBFE);
    weatherStorm = const Color(0xFF6366F1);
    weatherFog = const Color(0xFFCBD5E1);
  }

  AquaPalate.dark() : super() {
    // Brand
    brand = const Color(0xFF38BDF8);

    // Surfaces & text (Apple dark-mode system pattern)
    background = const Color(0xFF000000);        // systemBackground
    surface = const Color(0xFF1C1C1E);            // secondarySystemBackground
    surfaceSecondary = const Color(0xFF2C2C2E);   // tertiarySystemBackground
    onSurface = const Color(0xFFFFFFFF);          // label
    onSurfaceVariant = const Color(0xFF98989F);   // secondaryLabel
    border = const Color(0xFF38383A);             // separator

    // Semantic (Apple system colors, dark variants)
    success = const Color(0xFF30D158);            // systemGreen
    warning = const Color(0xFFFFD60A);            // systemYellow
    error = const Color(0xFFFF453A);              // systemRed

    // Weather
    weatherClear = const Color(0xFFFCD34D);
    weatherPartlyCloudy = const Color(0xFFCBD5E1);
    weatherCloudy = const Color(0xFF94A3B8);
    weatherRain = const Color(0xFF60A5FA);
    weatherSnow = const Color(0xFFE0E7FF);
    weatherStorm = const Color(0xFF818CF8);
    weatherFog = const Color(0xFFE2E8F0);
  }
}
