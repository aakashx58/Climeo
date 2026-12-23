import 'package:climeo/features/weather/domain/entities/weather_entity.dart';
import 'package:climeo/features/weather/domain/entities/weather_forecast.dart';

class WeatherModel {
  final String cityName;
  final double temperature;
  final String condition;
  final int humidity;
  final double windSpeed;
  final int weatherCode;
  final List<DailyForecast> forecast;

  const WeatherModel({
    required this.cityName,
    required this.temperature,
    required this.condition,
    required this.humidity,
    required this.windSpeed,
    required this.weatherCode,
    required this.forecast,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    final current = json['current'] as Map<String, dynamic>?;
    final daily = json['daily'] as Map<String, dynamic>?;

    if (current == null || daily == null) {
      throw FormatException('Invalid weather API response');
    }

    final weatherCode = (current['weather_code'] as num?)?.toInt() ?? 0;
    final condition = _mapWeatherCode(weatherCode);

    final times = (daily['time'] as List<dynamic>?) ?? <dynamic>[];
    final maxTemps = (daily['temperature_2m_max'] as List<dynamic>?) ?? <dynamic>[];
    final minTemps = (daily['temperature_2m_min'] as List<dynamic>?) ?? <dynamic>[];
    final dailyCodes = (daily['weather_code'] as List<dynamic>?) ?? <dynamic>[];

    final forecastList = <DailyForecast>[];
    for (int i = 0; i < times.length; i++) {
      forecastList.add(
        DailyForecast(
          date: times[i] as String? ?? '',
          maxTemp: (maxTemps[i] as num?)?.toDouble() ?? 0.0,
          minTemp: (minTemps[i] as num?)?.toDouble() ?? 0.0,
          weatherCode: (dailyCodes[i] as num?)?.toInt() ?? 0,
        ),
      );
    }

    return WeatherModel(
      cityName: json['cityName'] as String? ?? 'Unknown',
      temperature: (current['temperature_2m'] as num?)?.toDouble() ?? 0.0,
      condition: condition,
      humidity: (current['relative_humidity_2m'] as num?)?.toInt() ?? 0,
      windSpeed: (current['wind_speed_10m'] as num?)?.toDouble() ?? 0.0,
      weatherCode: weatherCode,
      forecast: forecastList,
    );
  }

  /// Convert to domain entity
  WeatherEntity toEntity() {
    return WeatherEntity(
      cityName: cityName,
      temperature: temperature,
      condition: condition,
      humidity: humidity,
      windSpeed: windSpeed,
      weatherCode: weatherCode,
      forecast: forecast
          .map(
            (f) => WeatherForecast(
              date: f.date,
              maxTemp: f.maxTemp,
              minTemp: f.minTemp,
              weatherCode: f.weatherCode,
            ),
          )
          .toList(),
    );
  }

  static String _mapWeatherCode(int code) {
    switch (code) {
      case 0:
        return 'Clear';
      case 1:
        return 'Mainly clear';
      case 2:
        return 'Partly cloudy';
      case 3:
        return 'Overcast';
      case 45:
      case 48:
        return 'Fog';
      case 51:
      case 53:
      case 55:
      case 56:
      case 57:
        return 'Drizzle';
      case 61:
      case 63:
      case 65:
      case 66:
      case 67:
        return 'Rain';
      case 71:
      case 73:
      case 75:
      case 77:
      case 85:
      case 86:
        return 'Snow';
      case 80:
      case 81:
      case 82:
        return 'Rain showers';
      case 95:
      case 96:
      case 99:
        return 'Thunderstorm';
      default:
        return 'Unknown';
    }
  }
}

/// A single day's forecast from the API.
class DailyForecast {
  final String date;
  final double maxTemp;
  final double minTemp;
  final int weatherCode;

  const DailyForecast({
    required this.date,
    required this.maxTemp,
    required this.minTemp,
    required this.weatherCode,
  });
}
