import 'package:hugeicons/hugeicons.dart';

typedef AppIconData = List<List<dynamic>>;


/// All icon mappings for Climeo, backed by the real HugeIcons package
/// (stroke-rounded free set). Render with the [AppIcon] widget.
class AppIcons {
  AppIcons._();

  

  // --- Weather condition icons ---
  static const AppIconData weatherSunny = HugeIcons.strokeRoundedSun01;
  static const AppIconData weatherCloudy = HugeIcons.strokeRoundedCloud;
  static const AppIconData weatherPartlyCloudy =
      HugeIcons.strokeRoundedSunCloud02;
  static const AppIconData weatherRain = HugeIcons.strokeRoundedCloudMidRain;
  static const AppIconData weatherSnow = HugeIcons.strokeRoundedSnowflake;
  static const AppIconData weatherStorm = HugeIcons.strokeRoundedCloudLightning;
  static const AppIconData weatherFog = HugeIcons.strokeRoundedCloudFog;
  static const AppIconData weatherWind = HugeIcons.strokeRoundedWind;
  static const AppIconData weatherHumidity = HugeIcons.strokeRoundedHumidity;

  // --- UI action icons ---
  static const AppIconData search = HugeIcons.strokeRoundedSearch01;
  static const AppIconData settings = HugeIcons.strokeRoundedSettings01;
  static const AppIconData refresh = HugeIcons.strokeRoundedRefresh;
  static const AppIconData location = HugeIcons.strokeRoundedLocation01;
  static const AppIconData thermometer = HugeIcons.strokeRoundedThermometer;
  static const AppIconData moon = HugeIcons.strokeRoundedMoon;
  static const AppIconData sun = HugeIcons.strokeRoundedSun01;
  static const AppIconData alert = HugeIcons.strokeRoundedAlertCircle;

  /// Map an Open-Meteo weather code to a HugeIcon.
  static AppIconData weatherIconForCode(int weatherCode) {
    return _weatherIconMap[weatherCode] ?? _weatherIconMap[3]!;
  }

  static const Map<int, AppIconData> _weatherIconMap = {
    0: weatherSunny,
    1: weatherPartlyCloudy,
    2: weatherPartlyCloudy,
    3: weatherCloudy,
    45: weatherFog,
    48: weatherFog,
    51: weatherRain,
    53: weatherRain,
    55: weatherRain,
    56: weatherRain,
    57: weatherRain,
    61: weatherRain,
    63: weatherRain,
    65: weatherRain,
    66: weatherRain,
    67: weatherRain,
    71: weatherSnow,
    73: weatherSnow,
    75: weatherSnow,
    77: weatherSnow,
    80: weatherRain,
    81: weatherRain,
    82: weatherRain,
    85: weatherSnow,
    86: weatherSnow,
    95: weatherStorm,
    96: weatherStorm,
    99: weatherStorm,
  };
}
