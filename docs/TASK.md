# Climeo — Task Tracker

Tracks what's **done** and **left to do** for the Climeo weather app.

---

## ✅ Done

### Project Setup
- [x] Flutter project created (Flutter 3.50.3, package `com.example.climeo`)
- [x] Renamed to Climeo (Android, iOS, pubspec, Kotlin package, test imports)
- [x] Dependencies: `bloc`, `flutter_bloc`, `go_router`, `dio`, `get_it`, `shared_preferences`, `flutter_screenutil`, `hugeicons`, `geolocator`, `geocoding`, `freezed_annotation`, `json_annotation`
- [x] Dev dependencies: `flutter_lints`, `mocktail`, `build_runner`, `freezed`, `json_serializable`
- [x] Gradle caching / Kotlin incremental disabled (fixes Windows file-lock build failures)

### Documentation
- [x] `docs/PRD.md` · `docs/ARCHITECTURE.md` · `docs/PLAN.md` · `docs/UI_DESIGN.md` · `docs/TASK.md`
- [x] `README.md`

### Core Layer (`lib/core/`)
- [x] `constants/app_strings.dart` — all UI text
- [x] `constants/app_colors.dart` — `AppColor` base + `AquaPalate.light()/dark()` (single-token palette)
- [x] `constants/app_typography.dart` — all text styles (palette-driven colors)
- [x] `constants/app_spacing.dart` — spacing, radii, icon sizes
- [x] `constants/app_icons.dart` — HugeIcons mapping + weather-code map
- [x] `constants/app_assets.dart` — asset paths (logo)
- [x] `constants/app_keys.dart` — SharedPreferences keys
- [x] `di/injection_container.dart` — get_it registrations
- [x] `networking/dio_client.dart` — Dio with timeouts + error interceptor
- [x] `networking/exceptions.dart` — `AppException` hierarchy (network, server, timeout, city, cache, location)
- [x] `config/app_config.dart` — API base URLs + `--dart-define` overrides
- [x] `router/app_router.dart` + `router/app_routes.dart` — GoRouter graph + path constants
- [x] `storage/theme_preferences.dart` — theme persistence
- [x] `theme/app_theme.dart` + `theme/theme_mode.dart` — Cupertino theme per mode
- [x] `widgets/app_icon.dart` — HugeIcons renderer
- [x] `widgets/glass_container.dart` — liquid glass (`strong`/`subtle`/`pill`)

### Feature: Weather
- [x] Domain entities (`WeatherEntity`, `WeatherForecast`) + repository interface
- [x] Models with `fromJson` / `toEntity` (`WeatherModel`, `GeocodingModel`)
- [x] Remote datasource (Open-Meteo geocoding + forecast)
- [x] Local datasource (cached last result)
- [x] Location datasource (permission handling, position, reverse geocoding)
- [x] Repository impl (remote → cache fallback; location weather)
- [x] `WeatherBloc` (load / refresh / location events; specific error handling + retry flags)
- [x] Shared widgets (`WeatherCard`, `DetailRow`, `ForecastCard`, `ErrorState`, `EmptyState`, `LoadingState`, `WeatherSkeleton`)
- [x] Pages: home, city, search (pull-to-refresh, bloc-connected)

### Feature: Settings
- [x] `ThemeBloc` (load / change / persist, error handling)
- [x] `SettingsPage` — Light/Dark/System segmented control + About section

### Feature: Onboarding
- [x] Splash page (2 s timer, cancelled on dispose)
- [x] Onboarding — 3 slides + skip, persisted `has_seen_onboarding`

### App Shell
- [x] `main.dart` — bindings → get_it init → runApp
- [x] `app.dart` — slim root: `ScreenUtilInit` + `MultiBlocProvider` + `CupertinoApp.router`
- [x] `app.dart` split: router (`core/router`), splash + onboarding (`features/onboarding`), slide model
- [x] Route ordering fixed: `/weather/search` before `/weather/:city`

### UI / Theming
- [x] Cupertino UI with liquid glass cards
- [x] Light/Dark/System theme, instant switch + persistence
- [x] Single-token color palette; no `CupertinoColors` in widgets
- [x] Apple dark-mode system colors; dark-mode text visibility fixed
- [x] Real HugeIcons integration
- [x] Logo asset (`assets/images/logo.png`) on splash
- [x] Responsive sizing with `flutter_screenutil`

### Quality
- [x] `flutter analyze lib/` — 0 errors (only info-level `cupertino.dart` deprecation notices on Flutter 3.50)
- [x] Memory leak prevention — `Timer.cancel()`, `PageController.dispose()`, `TextEditingController.dispose()`, `Bloc.close()`
- [x] Error handling across datasources, repository, blocs, and UI states
- [x] App runs on Android emulator/device (debug build verified)

---

## ⏳ Left to Do

### Icons & Assets
- [x] Launcher app icon (Android/iOS) from `logo.png` via `flutter_launcher_icons`
- [x] Native launch screen matching the splash (Android drawable + iOS storyboard, light/dark)

### Testing
- [ ] Unit tests for `WeatherBloc`
- [ ] Unit tests for `ThemeBloc`
- [ ] Unit tests for `WeatherRepositoryImpl` (mock datasources)
- [ ] Widget tests for splash, onboarding, weather home
- [ ] Integration test: splash → onboarding → weather

### Polish & Release
- [ ] Strict lints in `analysis_options.yaml`
- [ ] Test on real iOS device
- [ ] `flutter build apk` (release)
- [ ] `flutter build ios` (requires macOS)
- [ ] Remove stale template test (`test/widget_test.dart` references old `MyApp`)

---

## 📋 Quick Reference

| Command | Purpose |
|---------|---------|
| `flutter pub get` | Install dependencies |
| `flutter analyze lib/` | Static analysis |
| `flutter run` | Run (debug) |
| `flutter build apk` | Android release build |
| `flutter build ios` | iOS release build (macOS) |

---

## 🗂 File Reference

```
lib/
├── main.dart
├── app.dart
├── core/
│   ├── config/app_config.dart
│   ├── constants/          # strings, colors, typography, spacing, icons, assets, keys
│   ├── di/injection_container.dart
│   ├── networking/         # dio_client, exceptions
│   ├── router/             # app_router, app_routes
│   ├── storage/theme_preferences.dart
│   ├── theme/              # app_theme, theme_mode
│   └── widgets/            # app_icon, glass_container
├── features/
│   ├── onboarding/presentation/
│   │   ├── models/onboarding_slide.dart
│   │   └── pages/          # splash_page, onboarding_page
│   ├── settings/presentation/
│   │   ├── bloc/theme_bloc.dart
│   │   └── pages/settings_page.dart
│   └── weather/
│       ├── domain/         # entities, repositories
│       ├── data/           # models, datasources, repository impl
│       └── presentation/   # bloc, widgets, pages
assets/images/logo.png
docs/                       # PRD, ARCHITECTURE, PLAN, UI_DESIGN, TASK
```
