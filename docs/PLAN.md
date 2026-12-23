# Implementation Plan — Climeo

Phases of the build, with current status. Granular tasks live in `TASK.md`.

## Phase 0 — Project Setup ✅

- Flutter project created, renamed to Climeo (`com.example.climeo`).
- Dependencies: `bloc`, `flutter_bloc`, `go_router`, `dio`, `get_it`, `shared_preferences`, `flutter_screenutil`, `hugeicons`, `geolocator`, `geocoding`, `freezed_annotation`, `json_annotation`.
- Dev: `flutter_lints`, `mocktail`, `build_runner`, `freezed`, `json_serializable`.
- Platform config: Android location permissions, iOS location usage description, Gradle caching disabled for Windows stability.

## Phase 1 — Core Infrastructure ✅

- DI container (`get_it`) with Dio, SharedPreferences, repositories and blocs.
- Dio client with timeouts and error interceptor.
- `AppException` hierarchy.
- Theme mode enum, `CupertinoThemeData`, theme persistence.
- Single-token color palette (`AppColor` + `AquaPalate` light/dark).
- Centralized constants: strings, colors, typography, spacing, icons, assets, keys.
- Liquid glass widget (`GlassContainer` + presets).

## Phase 2 — Settings (Theme) ✅

- `ThemeBloc` (load / change / persist) with error handling.
- `SettingsPage`: Light/Dark/System segmented control, About section (version, privacy, terms).
- Theme applies instantly and persists across restarts.

## Phase 3 — Weather Data Layer ✅

- Domain: `WeatherEntity`, `WeatherForecast`, `WeatherRepository` interface.
- Data: `WeatherModel` / `GeocodingModel` (JSON mapping), remote datasource (Open-Meteo), local cache datasource, repository implementation with cache fallback.
- Location datasource: permission handling, position, reverse geocoding.

## Phase 4 — Weather Presentation ✅

- `WeatherBloc`: load / refresh / location events; loading, loaded, error states; specific exception handling with retry flags.
- Shared widgets: `WeatherCard`, `DetailRow`, `ForecastCard`, `ErrorState`, `EmptyState`, `LoadingState`, `WeatherSkeleton`.
- Pages: home, city, search.

## Phase 5 — App Shell & Navigation ✅

- `main.dart`: get_it init → run app.
- `app.dart`: `ScreenUtilInit` + `MultiBlocProvider` + `CupertinoApp.router`.
- GoRouter graph in `core/router/` with route constants.
- Splash (2 s) → onboarding (first launch, skippable) → weather.

## Phase 6 — Polish & Hardening 🔄 (partial)

Done:
- ✅ Dark-mode text visibility fix + Apple-style dark palette
- ✅ Real HugeIcons package integration
- ✅ App logo asset used on splash
- ✅ `app.dart` split into router / pages / models
- ✅ README

Remaining:
- ⬜ Launcher app icon + native launch screen (Android/iOS)
- ⬜ Unit tests: `WeatherBloc`, `ThemeBloc`, `WeatherRepositoryImpl`
- ⬜ Widget tests: splash, onboarding, weather home
- ⬜ Integration test: splash → onboarding → weather
- ⬜ Strict `analysis_options.yaml` lints
- ⬜ Release builds: `flutter build apk`, `flutter build ios` (macOS required)

## Phase 7 — Post-MVP Backlog

- Favorites / saved cities.
- °C / °F unit toggle.
- Severe weather alerts & notifications.
- Hourly forecast.
