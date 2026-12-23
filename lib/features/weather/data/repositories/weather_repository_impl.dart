import 'package:climeo/core/networking/exceptions.dart';
import 'package:climeo/features/weather/domain/entities/weather_entity.dart';
import 'package:climeo/features/weather/domain/repositories/weather_repository.dart';
import 'package:climeo/features/weather/data/datasources/location_datasource.dart';
import 'package:climeo/features/weather/data/datasources/weather_local_datasource.dart';
import 'package:climeo/features/weather/data/datasources/weather_remote_datasource.dart';

/// Repository implementation: tries remote first, falls back to cache.
class WeatherRepositoryImpl implements WeatherRepository {
  final WeatherRemoteDatasource _remote;
  final WeatherLocalDatasource _local;
  final LocationDatasource _location;

  WeatherRepositoryImpl(this._remote, this._local, this._location);

  @override
  Future<WeatherEntity> getWeather(String city) async {
    try {
      // Try remote first
      final location = await _remote.searchCity(city);
      final weatherModel = await _remote.fetchWeather(
        latitude: location.latitude,
        longitude: location.longitude,
        cityName: location.name,
      );

      // Cache the result for offline use
      await _local.cacheWeather(weatherModel.toEntity());

      return weatherModel.toEntity();
    } on CityNotFoundException {
      rethrow;
    } on NoInternetException {
      // Fall back to cache when offline
      final cached = _local.getCachedWeather();
      if (cached != null) return cached;
      rethrow;
    } on CacheException {
      rethrow;
    } catch (e) {
      // On any other error, try cache
      try {
        final cached = _local.getCachedWeather();
        if (cached != null) return cached;
      } catch (_) {
        // ignore cache read errors
      }
      throw ServerException('Unexpected error: $e');
    }
  }

  @override
  Future<WeatherEntity> getWeatherByLocation() async {
    // Location/permission errors propagate to the bloc for specific UI messages.
    final position = await _location.getCurrentPosition();
    final cityName = await _location.getCityName(
      position.latitude,
      position.longitude,
    );

    final weatherModel = await _remote.fetchWeather(
      latitude: position.latitude,
      longitude: position.longitude,
      cityName: cityName,
    );

    await _local.cacheWeather(weatherModel.toEntity());

    return weatherModel.toEntity();
  }
}
