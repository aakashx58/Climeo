import 'package:climeo/features/weather/domain/entities/weather_forecast.dart';

/// Domain entity representing weather data for a city.
class WeatherEntity {
  final String cityName;
  final double temperature;
  final String condition;
  final int humidity;
  final double windSpeed;
  final int weatherCode;
  final List<WeatherForecast> forecast;

  const WeatherEntity({
    required this.cityName,
    required this.temperature,
    required this.condition,
    required this.humidity,
    required this.windSpeed,
    required this.weatherCode,
    required this.forecast,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WeatherEntity &&
        other.cityName == cityName &&
        other.temperature == temperature &&
        other.condition == condition &&
        other.humidity == humidity &&
        other.windSpeed == windSpeed &&
        other.weatherCode == weatherCode &&
        listEquals(other.forecast, forecast);
  }

  @override
  int get hashCode =>
      cityName.hashCode ^
      temperature.hashCode ^
      condition.hashCode ^
      humidity.hashCode ^
      windSpeed.hashCode ^
      weatherCode.hashCode ^
      forecast.hashCode;

  @override
  String toString() {
    return 'WeatherEntity(cityName: $cityName, temperature: $temperature, condition: $condition, humidity: $humidity, windSpeed: $windSpeed, weatherCode: $weatherCode, forecast: $forecast)';
  }
}

bool listEquals<T>(List<T>? a, List<T>? b) {
  if (a == null && b == null) return true;
  if (a == null || b == null || a.length != b.length) return false;
  for (int i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}
