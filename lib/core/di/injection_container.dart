import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:climeo/core/networking/dio_client.dart';
import 'package:climeo/core/storage/theme_preferences.dart';
import 'package:climeo/features/settings/presentation/bloc/theme_bloc.dart';
import 'package:climeo/features/weather/data/datasources/location_datasource.dart';
import 'package:climeo/features/weather/data/datasources/weather_local_datasource.dart';
import 'package:climeo/features/weather/data/datasources/weather_remote_datasource.dart';
import 'package:climeo/features/weather/data/repositories/weather_repository_impl.dart';
import 'package:climeo/features/weather/domain/repositories/weather_repository.dart';
import 'package:climeo/features/weather/presentation/bloc/weather_bloc.dart';

/// Global service locator instance.
final sl = GetIt.instance;

/// Initializes all dependencies for the app.
/// Call this in main() before runApp().
Future<void> init() async {
  final prefs = await SharedPreferences.getInstance();

  // Core - Dio client
  final dioClient = DioClient();
  sl.registerLazySingleton(() => dioClient.instance);

  // Core storage
  sl.registerLazySingleton(() => prefs);
  sl.registerLazySingleton(() => ThemePreferences(prefs));

  // Weather data sources
  sl.registerLazySingleton(
    () => WeatherRemoteDatasource(sl<Dio>()),
  );
  sl.registerLazySingleton(
    () => WeatherLocalDatasource(prefs),
  );
  sl.registerLazySingleton(() => LocationDatasource());

  // Weather repository (registered under the abstract type used by the bloc)
  sl.registerLazySingleton<WeatherRepository>(
    () => WeatherRepositoryImpl(
      sl<WeatherRemoteDatasource>(),
      sl<WeatherLocalDatasource>(),
      sl<LocationDatasource>(),
    ),
  );

  // Blocs
  sl.registerFactory(() => ThemeBloc(sl<ThemePreferences>()));
  sl.registerFactory(() => WeatherBloc());
}
