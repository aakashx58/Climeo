# Product Requirements Document (PRD) — Climeo

## 1. Overview

| Field | Value |
|-------|-------|
| **Product Name** | Climeo |
| **Bundle / Package ID** | `com.example.climeo` |
| **Version** | 1.0.0 |
| **Platforms** | iOS, Android |
| **UI Toolkit** | Flutter + Cupertino widgets |
| **State Management** | Bloc (`bloc` + `flutter_bloc`) |
| **Navigation** | GoRouter |
| **Networking** | Dio |
| **Dependency Injection** | get_it |
| **Icons** | HugeIcons (`hugeicons` package) |
| **Responsive** | flutter_screenutil |
| **Theme** | Light / Dark / System (persisted) |
| **Data Source** | Open-Meteo (free, no API key) |
| **Location** | geolocator + geocoding |

## 2. Problem Statement

Users need a simple, native-feeling weather app that:
- Shows current weather and a short forecast for any city or their location.
- Respects the device's appearance preference (light/dark) and allows manual switching.
- Feels at home on iOS (Cupertino) while staying consistent on Android.
- Loads real, up-to-date weather data and never shows a broken or blank screen.

## 3. Goals & Success Metrics

### Goals
1. Production-ready Flutter weather app using feature-first architecture.
2. Light/dark/system theme with a persistent user preference.
3. Cupertino widgets as the primary design language.
4. Real weather data from Open-Meteo with proper error handling.
5. Typed, deep-linkable routes via GoRouter.
6. Testable, maintainable code with Bloc + repository pattern.

### Success Metrics
| Metric | Target |
|--------|--------|
| App launch to first weather display | < 3 s (cached), < 8 s (fresh network) |
| Theme toggle persistence | Survives app restart |
| Network failure handling | Error state with retry, never blank |
| Crash-free sessions | 99.9 % |
| Locations supported | Any city searchable by name |

## 4. User Stories

### Core (MVP) — implemented
1. As a user, I want to see the weather for a default city when I open the app.
2. As a user, I want to search for a city and view its weather.
3. As a user, I want to see temperature, condition, humidity, wind and a 3-day forecast.
4. As a user, I want the app to switch between light and dark mode.
5. As a user, I want the theme to persist across launches.
6. As a user, I want to see the weather at my current location.
7. As a user, I want onboarding on first launch (with skip).

### Nice-to-have (Post-MVP)
8. Favorites / saved cities list.
9. Severe weather alerts / notifications.
10. Unit preferences (°C / °F).
11. Hourly forecast detail.

## 5. Functional Requirements

| ID | Requirement | Status |
|----|-------------|--------|
| FR-01 | Display current temperature, condition, humidity, wind and icon for a city. | ✅ |
| FR-02 | Show a 3-day daily forecast (high/low, condition icon). | ✅ |
| FR-03 | Search a city by name and load its weather. | ✅ |
| FR-04 | Support light and dark themes (plus system). | ✅ |
| FR-05 | Persist the user's theme choice locally. | ✅ |
| FR-06 | Use Cupertino-styled navigation, controls and dialogs. | ✅ |
| FR-07 | Show a loading state while fetching weather. | ✅ |
| FR-08 | Show an error state with retry on failure. | ✅ |
| FR-09 | Cache the last successful weather for offline viewing. | ✅ |
| FR-10 | Deep-link to a city weather screen (`/weather/:city`). | ✅ |
| FR-11 | Show weather for the device's current location with permission handling. | ✅ |
| FR-12 | Show splash + 3-slide onboarding with skip on first launch. | ✅ |

## 6. Non-Functional Requirements

| Category | Requirement |
|----------|-------------|
| **Performance** | Initial render < 2 s; 10 s network timeout. |
| **Reliability** | Cache fallback on network failure. |
| **Accessibility** | Dynamic type support; sufficient contrast in both themes. |
| **Maintainability** | Feature-first structure; all text/colors/typography/spacing/icons centralized in `lib/core/constants/`. |
| **Security** | No committed API keys (Open-Meteo needs none; overrides via `--dart-define`). |
| **Observability** | Dio logging in debug; bloc states observable via DevTools. |

## 7. Out of Scope (MVP)

- User accounts / authentication (explicitly not planned).
- Push notifications.
- Subscriptions / paid features.
- Map-based weather view.
- Historical climate data.

## 8. Design Language

- **Apple-inspired, clean & minimal** Cupertino UI.
- **Single-token color palette**: one `AppColor` class holding both light and dark shades (`AquaPalate.light()` / `AquaPalate.dark()`), resolved via `AppColor.of(context)`.
- **Apple dark-mode pattern** for the dark palette (system background / label / separator colors).
- **Liquid glass** surfaces via `BackdropFilter` + `ImageFilter.blur` (works on both platforms, no external package).
- **HugeIcons** for all icons, rendered through an `AppIcon` widget.
- **Responsive sizing** with `flutter_screenutil`.
- **No hardcoded values in widgets** — text, colors, typography, spacing, icons and assets come from const files.

## 9. Acceptance Criteria

- [x] Builds in debug on Android (verified on emulator/device).
- [x] Light/dark/system toggle applies instantly and persists across restarts.
- [x] Searching a city returns real weather data.
- [x] Invalid city or network error shows a retryable error screen.
- [x] Weather screen shows temperature, condition, humidity, wind, forecast.
- [x] All screens navigate via GoRouter named paths.
- [x] Location weather with permission handling.
- [ ] Automated tests for bloc/repository logic (pending).
- [ ] Release builds for Android/iOS (pending).
- [x] No committed API keys.

## Appendices

### A. API Reference
Open-Meteo (chosen):
- Geocoding: `https://geocoding-api.open-meteo.com/v1/search?name={city}`
- Forecast: `https://api.open-meteo.com/v1/forecast?latitude=…&longitude=…&current=temperature_2m,relative_humidity_2m,weather_code,wind_speed_10m&daily=weather_code,temperature_2m_max,temperature_2m_min&timezone=auto`

Base URLs are overridable at build time via `--dart-define` (`WEATHER_API_BASE_URL`, `GEOCODING_API_BASE_URL`).

### B. Glossary
- **Bloc:** Business Logic Component; separates UI from business logic via events/states.
- **Repository:** Abstraction that is the single source of truth for data (remote + local).
- **Feature-first:** Code grouped by feature (`lib/features/weather/`), not by layer.
- **Palette token:** A named color holding light and dark shades, resolved per theme.
