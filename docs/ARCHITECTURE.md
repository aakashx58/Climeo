# Architecture Document — Climeo

## 1. Architecture Style: Feature-First

Code is organized by **feature**. Each feature owns its UI, state, data and models. Shared code lives in `core/`.

```
lib/
├── main.dart                        # Entry: get_it init → runApp
├── app.dart                         # Root widget: ScreenUtilInit + BlocProviders + CupertinoApp.router
├── core/
│   ├── config/
│   │   └── app_config.dart          # API base URLs, --dart-define overrides, timeout
│   ├── constants/                   # Every text/color/style/size/icon/asset/key
│   │   ├── app_strings.dart         # All UI text
│   │   ├── app_colors.dart          # AppColor base + AquaPalate (light/dark)
│   │   ├── app_typography.dart      # All text styles
│   │   ├── app_spacing.dart         # Spacing, radii, icon sizes
│   │   ├── app_icons.dart           # HugeIcons mapping + weather-code map
│   │   ├── app_assets.dart          # Asset paths (logo)
│   │   └── app_keys.dart            # SharedPreferences keys
│   ├── di/
│   │   └── injection_container.dart # get_it registrations
│   ├── networking/
│   │   ├── dio_client.dart         # Configured Dio + error interceptor
│   │   └── exceptions.dart         # AppException hierarchy
│   ├── router/
│   │   ├── app_router.dart         # GoRouter graph
│   │   └── app_routes.dart         # Route path constants
│   ├── storage/
│   │   └── theme_preferences.dart  # Theme persistence
│   ├── theme/
│   │   ├── app_theme.dart          # CupertinoThemeData per theme mode
│   │   └── theme_mode.dart         # ThemeMode enum (light/dark/system)
│   └── widgets/
│       ├── app_icon.dart           # Renders HugeIcons path data
│       └── glass_container.dart    # Liquid glass + presets
│
├── features/
│   ├── onboarding/
│   │   └── presentation/
│   │       ├── models/onboarding_slide.dart
│   │       └── pages/
│   │           ├── splash_page.dart
│   │           └── onboarding_page.dart
│   │
│   ├── settings/
│   │   └── presentation/
│   │       ├── bloc/theme_bloc.dart
│   │       └── pages/settings_page.dart
│   │
│   └── weather/
│       ├── domain/
│       │   ├── entities/weather_entity.dart      # WeatherEntity
│       │   ├── entities/weather_forecast.dart    # WeatherForecast
│       │   └── repositories/weather_repository.dart
│       ├── data/
│       │   ├── models/weather_model.dart         # fromJson + toEntity
│       │   ├── models/geocoding_model.dart
│       │   ├── datasources/weather_remote_datasource.dart  # Dio → Open-Meteo
│       │   ├── datasources/weather_local_datasource.dart   # SharedPreferences cache
│       │   ├── datasources/location_datasource.dart        # GPS + reverse geocoding
│       │   └── repositories/weather_repository_impl.dart
│       └── presentation/
│           ├── bloc/weather_bloc.dart
│           ├── widgets/weather_widgets.dart      # Card, DetailRow, ForecastCard, states
│           └── pages/
│               ├── weather_home_page.dart
│               ├── weather_city_page.dart
│               └── weather_search_page.dart
```

### Layer Responsibilities

| Layer | Responsibility | Depends on |
|-------|---------------|------------|
| **Presentation** | UI, Bloc (events/states), pages, widgets | Domain |
| **Domain** | Business entities, repository interfaces | Nothing (pure Dart) |
| **Data** | API (Dio), local cache, GPS, models, repository impl | Domain |
| **Core** | Networking, theme, palette, DI, router, constants, shared widgets | Nothing |

**Dependency rule:** inner layers never depend on outer layers. `data` implements `domain`; `presentation` depends on `domain` only.

## 2. State Management: Bloc

- One bloc per concern: `ThemeBloc` (settings feature), `WeatherBloc` (weather feature).
- Events = user intents; states = immutable UI states.
- Pages that own a bloc instance create it via `sl<Bloc>()` and close it in `dispose()` to prevent leaks.
- Error states carry a message and a `canRetry` flag; the UI decides whether to show a retry button.

## 3. Navigation: GoRouter

Declared in `core/router/app_router.dart` with path constants in `app_routes.dart`.

| Route | Page |
|-------|------|
| `/splash` | SplashPage (initial location) |
| `/onboarding` | OnboardingPage |
| `/weather` | WeatherHomePage |
| `/weather/search` | WeatherSearchPage (**must precede** `/weather/:city`) |
| `/weather/:city` | WeatherCityPage |
| `/settings` | SettingsPage |

`/` redirects to `/splash`. Splash then redirects to `/onboarding` (first launch) or `/weather` using the persisted `AppKeys.hasSeenOnboarding` flag.

## 4. Networking: Dio

- Single configured `Dio` instance from `core/networking/dio_client.dart`, registered in get_it.
- 10 s connect/receive/send timeouts, JSON headers.
- Error interceptor maps `DioException` → `AppException` types.

## 5. Error Handling

`AppException` hierarchy (`core/networking/exceptions.dart`):

- `NoInternetException`, `ServerException`, `TimeoutException`, `CityNotFoundException`, `CacheException`
- `LocationPermissionDeniedException` (with `permanentlyDenied`), `LocationServicesDisabledException`, `LocationUnavailableException`

Flow: datasource throws → repository maps/falls back to cache → bloc catches specific types → emits `WeatherError(message, canRetry)` → UI shows `ErrorState` with retry.

## 6. Theme & Color System

- **`ThemeMode`** enum (light/dark/system) persisted via `ThemePreferences` (`AppKeys.themeMode`).
- **`ThemeBloc`** drives `CupertinoApp.theme` through `AppTheme.themeData(mode)`.
- **Single-token palette** (`core/constants/app_colors.dart`):

```dart
class AppColor {
  late Color brand;               // one token per color
  late Color background;
  // …
  static AppColor of(BuildContext context);       // resolves by brightness
  static AppColor ofBrightness(Brightness b);
  Color weatherColor(int code);
}

class AquaPalate extends AppColor {
  AquaPalate.light() : super() { /* light shades */ }
  AquaPalate.dark()  : super() { /* dark shades */ }
}
```

- Widgets never use Cupertino dynamic colors directly; typography and widgets resolve colors from the palette (`AppColor.of(context).onSurface`), which fixed dark-mode readability.
- Dark palette follows Apple's dark-mode system colors (background `#000000`, surface `#1C1C1E`, secondary `#2C2C2E`, separator `#38383A`, label `#FFFFFF`).

## 7. Responsive Design

`flutter_screenutil` initialized once in `app.dart` (`ScreenUtilInit`, design size 375×812). Widgets size with `.w` / `.h` / `.sp`.

## 8. Icons

`hugeicons` (stroke-rounded free set) provides raw JSON path data. `AppIcons` maps semantic names (e.g. `weatherSunny` → `HugeIcons.strokeRoundedSun01`) and weather codes to icons; `AppIcon` widget renders them via `HugeIcon`. UI code never touches the package directly.

## 9. Liquid Glass

`GlassContainer` wraps `ClipRRect` + `BackdropFilter(ImageFilter.blur)` + translucent border/gradient. Presets: `strong` (hero cards), `subtle` (panels), `pill` (chips). Pure Flutter, identical on iOS and Android.

## 10. Dependency Injection (get_it)

Registered in `core/di/injection_container.dart`:
- `Dio`, `SharedPreferences`, `ThemePreferences`
- `WeatherRemoteDatasource`, `WeatherLocalDatasource`, `LocationDatasource`
- `WeatherRepository` (registered under the **abstract** type, so blocs resolve the interface)
- `ThemeBloc`, `WeatherBloc` (factories)

## 11. Conventions

- **No barrel/export files.** Import concrete files directly.
- No hardcoded strings, colors, text styles, spacing, icons or assets in widgets.
- Immutable models are plain Dart classes with `fromJson` factories (codegen deps like `freezed` are available but unused).
- Pages own their bloc lifecycle (`sl<>()` in `initState`, `close()` in `dispose`); controllers and timers are disposed.

## 12. Platform Configuration

- **Android**: `INTERNET` (default), `ACCESS_COARSE_LOCATION`, `ACCESS_FINE_LOCATION`; Gradle caching/incremental Kotlin disabled to avoid Windows file-lock build failures.
- **iOS**: `NSLocationWhenInUseUsageDescription` in `Info.plist`.

## 13. Testing Strategy

| Layer | Type | Tool |
|-------|------|------|
| Blocs | Unit | `flutter_test` |
| Repository | Unit (mock datasources) | `flutter_test` + `mocktail` |
| Widgets/Pages | Widget | `flutter_test` |
| Full flow | Integration | `integration_test` |

Not yet implemented — see `TASK.md`.
