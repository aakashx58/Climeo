import 'package:climeo/core/config/app_config.dart';
import 'package:climeo/core/networking/exceptions.dart';
import 'package:climeo/features/weather/data/models/geocoding_model.dart';
import 'package:climeo/features/weather/data/models/weather_model.dart';
import 'package:dio/dio.dart';

/// Remote datasource for weather data using Dio.
class WeatherRemoteDatasource {
  final Dio _dio;

  WeatherRemoteDatasource(this._dio);

  /// Search for a city by name, returning its coordinates.
  Future<GeocodingModel> searchCity(String city) async {
    final response = await _dio.get(
      '${AppConfig.geocodingBaseUrl}/search',
      queryParameters: {
        'name': city,
        'count': 1,
        'language': 'en',
        'format': 'json',
      },
    );
    final results = response.data['results'] as List?;
    if (results == null || results.isEmpty) {
      throw CityNotFoundException('No results found for "$city"');
    }
    return GeocodingModel.fromJson(results.first as Map<String, dynamic>);
  }

  /// Fetch current weather and forecast for given coordinates.
  Future<WeatherModel> fetchWeather({
    required double latitude,
    required double longitude,
    required String cityName,
  }) async {
    final response = await _dio.get(
      '${AppConfig.apiBaseUrl}/forecast',
      queryParameters: {
        'latitude': latitude,
        'longitude': longitude,
        'current':
            'temperature_2m,relative_humidity_2m,weather_code,wind_speed_10m',
        'daily': 'weather_code,temperature_2m_max,temperature_2m_min',
        'timezone': 'auto',
      },
    );
    final data = Map<String, dynamic>.from(response.data);
    data['cityName'] = cityName;
    return WeatherModel.fromJson(data);
  }
}
