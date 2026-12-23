# Climeo 🌤️

A clean, minimal weather app for iOS and Android built with Flutter. Apple-style Cupertino UI, liquid glass surfaces, light/dark mode, real-time weather data, and location-based forecasts.

---

## Features

- **Real-time weather** for any city (temperature, condition, humidity, wind)
- **3-day forecast** with weather condition icons
- **City search** with quick access to popular cities
- **Current location weather** via device GPS (with proper permission handling)
- **Light / Dark / System theme** with instant switching and persistence
- **Liquid glass UI** (frosted blur cards) that works on both platforms
- **Offline-friendly** — last successful weather result is cached locally
- **Splash screen + onboarding** (3 slides with skip)
- **Pull-to-refresh** on weather screens

## Tech Stack

| Concern | Choice |
|---|---|
| Framework | Flutter (Dart 3) |
| UI | Cupertino widgets, custom liquid glass |
| State management | Bloc (`bloc` + `flutter_bloc`) |
| Navigation | `go_router` |
| Networking | `dio` |
| Dependency injection | `get_it` |
| Local storage | `shared_preferences` |
| Models | Plain immutable classes (+ `freezed` available) |
| Icons | `hugeicons` |
| Responsive sizing | `flutter_screenutil` |
| Location | `geolocator` + `geocoding` |
| Weather data | [Open-Meteo](https://open-meteo.com/) (free, no API key) |

## Architecture

Feature-first, with a clean separation of layers:

```
lib/
├── main.dart                  # Entry: get_it init → runApp
├── app.dart                   # CupertinoApp.router + GoRouter + BlocProviders
│                              # Splash → Onboarding → Weather
├── core/                      # Cross-cutting concerns
│   ├── constants/             # All text, colors, typography, spacing, icons, assets
│   ├── config/                # API base URLs / environment config
│   ├── di/                    # get_it service locator
│   ├── networking/            # Dio client + exception hierarchy
│   ├── storage/               # SharedPreferences wrappers
│   ├── theme/                 # Cupertino theme + theme mode
│   └── widgets/               # Reusable widgets (AppIcon, GlassContainer)
└── features/
    ├── settings/              # Theme selection + about
    │   ├── presentation/
    │   │   ├── bloc/          # ThemeBloc
    │   │   └── pages/         # SettingsPage
    └── weather/               # Weather feature
        ├── domain/            # Entities, repository interface
        ├── data/              # Models, datasources (remote/local/location), repository impl
        └── presentation/      # WeatherBloc, pages, widgets
```

Layers: `presentation → domain ← data` (domain has no dependencies).

## Design System

- **One palette class** (`AppColor`) holding both light and dark shades, resolved per theme via `AppColor.of(context)`
- **Single tokens** for every color: `brand`, `background`, `surface`, `surfaceSecondary`, `onSurface`, `onSurfaceVariant`, `border`, `success`, `warning`, `error`, weather colors
- **No hardcoded values in widgets** — text, colors, typography, spacing, icons and assets all come from `lib/core/constants/`
- Apple-inspired dark mode (system background / label / separator colors)

## Getting Started

### Prerequisites
- Flutter 3.50+ (with Dart 3.14+)
- Android Studio / Xcode for device builds

### Install & run

```bash
flutter pub get
flutter run
```

### Build

```bash
flutter build apk    # Android
flutter build ios    # iOS (requires macOS)
```

### Platform permissions

- **Android** (`AndroidManifest.xml`): `ACCESS_COARSE_LOCATION`, `ACCESS_FINE_LOCATION`
- **iOS** (`Info.plist`): `NSLocationWhenInUseUsageDescription`

## API

Weather data comes from [Open-Meteo](https://open-meteo.com/) — free and keyless:

- Geocoding: `https://geocoding-api.open-meteo.com/v1/search?name={city}`
- Forecast: `https://api.open-meteo.com/v1/forecast?latitude=…&longitude=…&current=…&daily=…`

Base URLs can be overridden at build time:

```bash
flutter run --dart-define=WEATHER_API_BASE_URL=... --dart-define=GEOCODING_API_BASE_URL=...
```

## Project Docs

- [`docs/PRD.md`](docs/PRD.md) — Product requirements
- [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) — Architecture details
- [`docs/PLAN.md`](docs/PLAN.md) — Implementation plan
- [`docs/UI_DESIGN.md`](docs/UI_DESIGN.md) — UI/UX design spec
- [`docs/TASK.md`](docs/TASK.md) — Task tracker (done / left to do)

## Screens

| Screen | Route |
|---|---|
| Splash | `/splash` |
| Onboarding | `/onboarding` |
| Weather home | `/weather` |
| City weather | `/weather/:city` |
| City search | `/weather/search` |
| Settings | `/settings` |
