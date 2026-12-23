import 'package:climeo/features/weather/domain/entities/weather_entity.dart';

/// Abstract repository for weather data.
/// Implemented by WeatherRepositoryImpl in the data layer.
abstract class WeatherRepository {
  /// Fetches weather for the given [city] name.
  /// Throws CityNotFoundException if the city does not exist.
  /// Throws NoInternetException if there is no connection.
  /// Throws ServerException if the API fails.
  Future<WeatherEntity> getWeather(String city);

  /// Fetches weather for the device's current location.
  /// Throws LocationPermissionDeniedException if permission is denied.
  /// Throws LocationServicesDisabledException if location is off.
  /// Throws NoInternetException if there is no connection.
  Future<WeatherEntity> getWeatherByLocation();
}
