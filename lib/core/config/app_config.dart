/// Application configuration.
class AppConfig {
  AppConfig._();

  /// Base URL for the weather API.
  static String get apiBaseUrl =>
      const String.fromEnvironment('WEATHER_API_BASE_URL',
          defaultValue: 'https://api.open-meteo.com/v1');

  /// Base URL for geocoding API.
  static String get geocodingBaseUrl =>
      const String.fromEnvironment('GEOCODING_API_BASE_URL',
          defaultValue: 'https://geocoding-api.open-meteo.com/v1');

  /// API key (if required by the weather provider).
  static String? get apiKey {
    final value = const String.fromEnvironment('WEATHER_API_KEY');
    return value.isEmpty ? null : value;
  }

  /// Request timeout in seconds.
  static const int requestTimeout = 10;
}
