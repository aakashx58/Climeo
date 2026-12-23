import 'dart:convert';

import 'package:climeo/core/networking/exceptions.dart';
import 'package:climeo/features/weather/domain/entities/weather_entity.dart';
import 'package:climeo/features/weather/domain/entities/weather_forecast.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Local datasource that caches the last successful weather result.
class WeatherLocalDatasource {
  static const _keyCachedWeather = 'cached_weather';

  final SharedPreferences _prefs;

  WeatherLocalDatasource(this._prefs);

  /// Save the weather entity as a JSON string.
  Future<void> cacheWeather(WeatherEntity weather) async {
    try {
      await _prefs.setString(
        _keyCachedWeather,
        jsonEncode(_weatherToJson(weather)),
      );
    } catch (e) {
      throw CacheException('Failed to cache weather: $e');
    }
  }

  /// Retrieve the cached weather entity, or null if none exists.
  WeatherEntity? getCachedWeather() {
    try {
      final String? json = _prefs.getString(_keyCachedWeather);
      if (json == null) return null;
      return _weatherFromJson(jsonDecode(json) as Map<String, dynamic>);
    } catch (e) {
      throw CacheException('Failed to read cached weather: $e');
    }
  }

  Map<String, dynamic> _weatherToJson(WeatherEntity weather) {
    return {
      'cityName': weather.cityName,
      'temperature': weather.temperature,
      'condition': weather.condition,
      'humidity': weather.humidity,
      'windSpeed': weather.windSpeed,
      'weatherCode': weather.weatherCode,
      'forecast':
          weather.forecast
              .map(
                (f) => {
                  'date': f.date,
                  'maxTemp': f.maxTemp,
                  'minTemp': f.minTemp,
                  'weatherCode': f.weatherCode,
                },
              )
              .toList(),
    };
  }

  WeatherEntity _weatherFromJson(Map<String, dynamic> json) {
    return WeatherEntity(
      cityName: json['cityName'] as String? ?? 'Unknown',
      temperature: (json['temperature'] as num?)?.toDouble() ?? 0.0,
      condition: json['condition'] as String? ?? 'Unknown',
      humidity: (json['humidity'] as num?)?.toInt() ?? 0,
      windSpeed: (json['windSpeed'] as num?)?.toDouble() ?? 0.0,
      weatherCode: (json['weatherCode'] as num?)?.toInt() ?? 0,
      forecast:
          (json['forecast'] as List<dynamic>?)
              ?.map(
                (f) => WeatherForecast(
                  date: f['date'] as String? ?? '',
                  maxTemp: (f['maxTemp'] as num?)?.toDouble() ?? 0.0,
                  minTemp: (f['minTemp'] as num?)?.toDouble() ?? 0.0,
                  weatherCode: (f['weatherCode'] as num?)?.toInt() ?? 0,
                ),
              )
              .toList() ??
          [],
    );
  }
}
