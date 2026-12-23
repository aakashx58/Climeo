/// All route paths for Climeo.
class AppRoutes {
  AppRoutes._();

  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String weather = '/weather';
  static const String searchCity = '/weather/search';
  static const String settings = '/settings';

  /// City weather path, e.g. `/weather/london`.
  static String cityWeather(String city) => '/weather/$city';
}
