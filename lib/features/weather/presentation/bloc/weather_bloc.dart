import 'package:bloc/bloc.dart';
import 'package:climeo/core/constants/app_strings.dart';
import 'package:climeo/core/di/injection_container.dart';
import 'package:climeo/core/networking/exceptions.dart';
import 'package:climeo/features/weather/domain/entities/weather_entity.dart';
import 'package:climeo/features/weather/domain/repositories/weather_repository.dart';

sealed class WeatherEvent {}

final class WeatherLoadRequested extends WeatherEvent {
  final String city;
  WeatherLoadRequested(this.city);
}

final class WeatherRefreshRequested extends WeatherEvent {
  final String city;
  WeatherRefreshRequested(this.city);
}

/// Load weather for the device's current location.
final class WeatherLocationRequested extends WeatherEvent {}

sealed class WeatherState {}

final class WeatherInitial extends WeatherState {}

final class WeatherLoading extends WeatherState {}

final class WeatherLoaded extends WeatherState {
  final WeatherEntity weather;
  WeatherLoaded(this.weather);
}

final class WeatherError extends WeatherState {
  final String message;
  final bool canRetry;
  WeatherError(this.message, {this.canRetry = true});
}

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  WeatherBloc() : super(WeatherInitial()) {
    on<WeatherLoadRequested>(_onWeatherLoadRequested);
    on<WeatherRefreshRequested>(_onWeatherRefreshRequested);
    on<WeatherLocationRequested>(_onWeatherLocationRequested);
  }

  Future<void> _onWeatherLoadRequested(
    WeatherLoadRequested event,
    Emitter<WeatherState> emit,
  ) async {
    emit(WeatherLoading());
    try {
      final weather = await sl<WeatherRepository>().getWeather(event.city);
      emit(WeatherLoaded(weather));
    } on CityNotFoundException {
      emit(WeatherError(AppStrings.cityNotFound, canRetry: false));
    } on NoInternetException {
      emit(WeatherError(AppStrings.noInternet, canRetry: true));
    } on ServerException catch (e) {
      emit(WeatherError('Server error: ${e.message}', canRetry: true));
    } on CacheException catch (e) {
      emit(WeatherError('Cache error: ${e.message}', canRetry: false));
    } catch (e) {
      emit(WeatherError('Unexpected error: $e', canRetry: true));
    }
  }

  Future<void> _onWeatherRefreshRequested(
    WeatherRefreshRequested event,
    Emitter<WeatherState> emit,
  ) async {
    emit(WeatherLoading());
    try {
      final weather = await sl<WeatherRepository>().getWeather(event.city);
      emit(WeatherLoaded(weather));
    } on CityNotFoundException {
      emit(WeatherError(AppStrings.cityNotFound, canRetry: false));
    } on NoInternetException {
      emit(WeatherError(AppStrings.noInternet, canRetry: true));
    } on ServerException catch (e) {
      emit(WeatherError('Server error: ${e.message}', canRetry: true));
    } on CacheException catch (e) {
      emit(WeatherError('Cache error: ${e.message}', canRetry: false));
    } catch (e) {
      emit(WeatherError('Unexpected error: $e', canRetry: true));
    }
  }

  Future<void> _onWeatherLocationRequested(
    WeatherLocationRequested event,
    Emitter<WeatherState> emit,
  ) async {
    emit(WeatherLoading());
    try {
      final weather = await sl<WeatherRepository>().getWeatherByLocation();
      emit(WeatherLoaded(weather));
    } on LocationServicesDisabledException {
      emit(WeatherError(AppStrings.locationServicesDisabled, canRetry: true));
    } on LocationPermissionDeniedException catch (e) {
      emit(
        WeatherError(
          e.permanentlyDenied
              ? AppStrings.locationPermissionDeniedForever
              : AppStrings.locationPermissionDenied,
          canRetry: !e.permanentlyDenied,
        ),
      );
    } on LocationUnavailableException {
      emit(WeatherError(AppStrings.locationError, canRetry: true));
    } on NoInternetException {
      emit(WeatherError(AppStrings.noInternet, canRetry: true));
    } on ServerException catch (e) {
      emit(WeatherError('Server error: ${e.message}', canRetry: true));
    } catch (e) {
      emit(WeatherError('Unexpected error: $e', canRetry: true));
    }
  }
}
