
/// All UI text strings for Climeo.
/// Never hardcode text in widgets — reference these constants instead.
class AppStrings {
  AppStrings._();

  // --- App ---
  static const String appName = 'Climeo';

  // --- Navigation / Labels ---
  static const String settings = 'Settings';
  static const String searchCity = 'Search City';
  static const String cancel = 'Cancel';
  static const String searchPlaceholder = 'Enter city name';
  static const String threeDayForecast = '3-Day Forecast';
  static const String appearance = 'Appearance';
  static const String about = 'About';
  static const String appVersion = 'App Version';
  static const String appVersionValue = '1.0.0';
  static const String privacyPolicy = 'Privacy Policy';
  static const String termsOfService = 'Terms of Service';
  static const String privacyPolicyContent =
      'Climeo stores your theme preference and last weather result on your device only. Location is used solely to fetch local weather and is never stored or shared.';
  static const String termsOfServiceContent =
      'Climeo is provided as-is for personal weather information. Weather data is supplied by Open-Meteo and may be inaccurate. Do not rely on it for safety-critical decisions.';
  static const String close = 'Close';

  // --- Theme options ---
  static const String themeLight = 'Light';
  static const String themeDark = 'Dark';
  static const String themeSystem = 'System';

  // --- Forecast ---
  static const String today = 'Today';
  static const String tomorrow = 'Tomorrow';

  // --- Onboarding ---
  static const String skip = 'Skip';
  static const String next = 'Next';
  static const String getStarted = 'Get Started';
  static const String onboardingWeatherTitle = 'Real-time Weather';
  static const String onboardingWeatherSubtitle =
      'Get accurate weather data for any city around the world.';
  static const String onboardingThemeTitle = 'Light & Dark Mode';
  static const String onboardingThemeSubtitle =
      'Choose your preferred theme or follow your system settings.';
  static const String onboardingForecastTitle = 'Stay Prepared';
  static const String onboardingForecastSubtitle =
      'Check temperature, humidity, wind, and 3-day forecast at a glance.';

  // --- Weather details ---
  static const String humidity = 'Humidity';
  static const String wind = 'Wind';
  static const String pressure = 'Pressure';
  static const String feelsLike = 'Feels Like';

  // --- States ---
  static const String loading = 'Loading…';
  static const String errorTitle = 'Unable to load weather';
  static const String retry = 'Try Again';
  static const String noInternet = 'No internet connection';
  static const String cityNotFound = 'City not found';
  static const String searchEmptyState = 'Search for a city';
  static const String lastUpdated = 'Last updated';

  // --- Location ---
  static const String myLocation = 'My Location';
  static const String useMyLocation = 'Use my location';
  static const String locationServicesDisabled =
      'Location services are turned off. Please enable them in your device settings.';
  static const String locationPermissionDenied =
      'Location permission was denied. Tap the location button to try again.';
  static const String locationPermissionDeniedForever =
      'Location permission is permanently denied. Enable it for Climeo in your device settings.';
  static const String locationError =
      'Could not get your location. Please try again.';
}
