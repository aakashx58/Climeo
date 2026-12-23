# Climeo — UI/UX Design Specification

Final design reference. All values live in `lib/core/constants/`; widgets must not hardcode them.

---

## 1. Design Principles

| Principle | Description |
|-----------|-------------|
| **Clean & Minimal** | One primary action per screen, generous whitespace. |
| **Cupertino-first** | Native iOS feel on both platforms. |
| **Adaptive** | Light / Dark / System with instant, persisted switching. |
| **Apple dark pattern** | Dark mode uses iOS system colors (black background, elevated grays, white labels). |
| **Liquid glass** | Frosted translucent surfaces via `BackdropFilter`. |
| **Centralized constants** | No hardcoded text, colors, typography, spacing, icons or assets. |
| **Responsive** | Sizes scale via `flutter_screenutil` (`.w`/`.h`/`.sp`, design size 375×812). |

---

## 2. Color System

One palette class, one token per color, each holding **both shades**:

```dart
AppColor.of(context).brand       // resolves light/dark automatically
AppColor.of(context).background
```

Defined in `app_colors.dart` as `AppColor` (base) + `AquaPalate.light()` / `AquaPalate.dark()`.

### Tokens

| Token | Light | Dark | Usage |
|-------|-------|------|-------|
| `brand` | `#0EA5E9` | `#38BDF8` | Primary accent, links, active states |
| `background` | `#F8FAFC` | `#000000` | Page background |
| `surface` | `#FFFFFF` | `#1C1C1E` | Cards, sheets, glass base |
| `surfaceSecondary` | `#F1F5F9` | `#2C2C2E` | Secondary containers |
| `onSurface` | `#0F172A` | `#FFFFFF` | Primary text |
| `onSurfaceVariant` | `#64748B` | `#98989F` | Secondary text, labels |
| `border` | `#E2E8F0` | `#38383A` | Dividers, outlines |
| `success` | `#10B981` | `#30D158` | Positive states |
| `warning` | `#F59E0B` | `#FFD60A` | Caution |
| `error` | `#EF4444` | `#FF453A` | Errors, alerts |

### Weather condition colors

| Token | Light | Dark |
|-------|-------|------|
| `weatherClear` | `#FBBF24` | `#FCD34D` |
| `weatherPartlyCloudy` | `#94A3B8` | `#CBD5E1` |
| `weatherCloudy` | `#64748B` | `#94A3B8` |
| `weatherRain` | `#3B82F6` | `#60A5FA` |
| `weatherSnow` | `#BFDBFE` | `#E0E7FF` |
| `weatherStorm` | `#6366F1` | `#818CF8` |
| `weatherFog` | `#CBD5E1` | `#E2E8F0` |

Resolved by `AppColor.of(context).weatherColor(code)` using Open-Meteo weather codes.

> Rule: never use `CupertinoColors.*` dynamic colors in widgets — always palette tokens (this caused invisible text in dark mode before).

---

## 3. Typography (`AppTypography`)

| Token | Size | Weight | Color | Usage |
|-------|------|--------|-------|-------|
| `displayLarge` | 72 | w300 | `onSurface` | Current temperature |
| `headlineMedium` | 32 | w600 | `onSurface` | City name, section titles |
| `titleLarge` | 22 | w500 | `onSurface` | Condition text |
| `bodyLarge` | 17 | w400 | `onSurface` | Values, list items |
| `bodyMedium` | 15 | w400 | `onSurfaceVariant` | Supporting text |
| `labelLarge` | 14 | w600 | `onSurfaceVariant` | Section labels, day names |
| `captionMedium` | 12 | w400 | `onSurfaceVariant` | Footnotes |

Font family: `.SF Pro Text` (San Francisco on iOS, fallback elsewhere).

---

## 4. Spacing (`AppSpacing`)

| Token | Value |
|-------|-------|
| `xs` | 4 |
| `sm` | 8 |
| `md` | 16 |
| `lg` | 24 |
| `xl` | 32 |
| `borderRadius` | 20 |
| `borderRadiusXL` | 28 |
| `borderRadiusSm` | 12 |
| `iconSm` / `iconMd` / `iconLg` / `iconXl` | 16 / 20 / 24 / 32 |
| `iconWeather` / `iconWeatherForecast` | 64 / 32 |
| `cardPadding` / `cardPaddingSm` | 20 / 12 |
| `pagePadding` | 16 |

---

## 5. Icons (`AppIcons` + `AppIcon`)

Backed by the real `hugeicons` package (stroke-rounded). Render with `AppIcon(AppIcons.x, size:, color:)`.

| Purpose | HugeIcons source |
|---------|------------------|
| Clear | `strokeRoundedSun01` |
| Partly cloudy | `strokeRoundedSunCloud02` |
| Cloudy | `strokeRoundedCloud` |
| Rain | `strokeRoundedCloudMidRain` |
| Snow | `strokeRoundedSnowflake` |
| Storm | `strokeRoundedCloudLightning` |
| Fog | `strokeRoundedCloudFog` |
| Wind | `strokeRoundedWind` |
| Humidity | `strokeRoundedHumidity` |
| Search | `strokeRoundedSearch01` |
| Settings | `strokeRoundedSettings01` |
| Refresh | `strokeRoundedRefresh` |
| Location | `strokeRoundedLocation01` |
| Thermometer | `strokeRoundedThermometer` |
| Moon / Sun | `strokeRoundedMoon` / `strokeRoundedSun01` |
| Alert | `strokeRoundedAlertCircle` |

---

## 6. Liquid Glass (`GlassContainer`)

`ClipRRect` + `BackdropFilter(ImageFilter.blur)` + translucent fill, border and gradient. Pure Flutter → identical on iOS and Android.

| Preset | Blur σ | Fill opacity | Border | Use |
|--------|--------|--------------|--------|-----|
| `strong` | 28 | 0.16 | 0.22 | Hero weather card, onboarding art |
| `subtle` | 14 | 0.08 | 0.12 | Detail panels, settings cards |
| `pill` | 16 | 0.14 | 0.20 | Chips / toggles |

---

## 7. Screens

### 7.1 Splash (`/splash`)
- Background `background`.
- Centered logo (`assets/images/logo.png`, 120 sp) + "Climeo" (`headlineMedium`).
- After 2 s → `/onboarding` (first launch) or `/weather`.
- `Timer` cancelled in `dispose`.

### 7.2 Onboarding (`/onboarding`) — 3 slides
- Skip button (top-right).
- Slide: glass-framed weather icon (72 sp, condition color), title (`headlineMedium`), subtitle (`bodyLarge`).
- Dot indicators (active dot widens to 24).
- Primary button: "Next" → "Get Started" on the last slide.
- `PageController` disposed; completion persists `has_seen_onboarding`.

### 7.3 Weather Home (`/weather`)
- `CupertinoNavigationBar`:
  - Leading: location icon (current-location weather).
  - Middle: "Climeo".
  - Trailing: search icon, settings icon.
- `CupertinoSliverRefreshControl` for pull-to-refresh.
- Body states: `WeatherSkeleton` (loading) / content / `ErrorState` (retry) .
- Content:
  - **WeatherCard** (glass `strong`): city, "Last updated", 64 sp condition icon, temperature (`displayLarge`, condition color), condition text.
  - **Details panel** (glass `subtle`): Humidity %, Wind km/h with icons + divider.
  - **3-Day Forecast**: horizontal `ForecastCard` list (day name, icon, max/min).

### 7.4 City Weather (`/weather/:city`)
Same layout as home, navigation bar shows the city name with a back button.

### 7.5 City Search (`/weather/search`)
- `CupertinoSearchTextField` at top.
- Recent/popular city list (`CupertinoListTile` + location icon + chevron).
- Empty state when no match.
- Tap or submit → `/weather/:city`.

### 7.6 Settings (`/settings`)
- Appearance section (glass `subtle`): `CupertinoSlidingSegmentedControl` with Light (sun), Dark (moon), System (settings) icons + labels; bound to `ThemeBloc`.
- Inline error text if theme persistence fails.
- About section (glass `subtle`): App Version, Privacy Policy, Terms of Service (open `CupertinoAlertDialog`).

---

## 8. Theme Behavior

- Default: **System** (follows OS). Light/Dark override manually.
- Persisted in `SharedPreferences` under `theme_mode`.
- Applied instantly through `ThemeBloc` → `CupertinoApp.theme`.
- In system mode the `CupertinoThemeData.brightness` is left null so the platform appearance drives it.

---

## 9. States

| State | Visual | Trigger |
|-------|--------|---------|
| Loading | `WeatherSkeleton` / `CupertinoActivityIndicator` | Initial or refresh fetch |
| Error | `ErrorState`: alert icon, title, message, "Try Again" | API / network / server failure |
| Permission denied | `ErrorState` with guidance text (retry or settings) | Location permission |
| City not found | `ErrorState` (no retry) | Invalid search |
| Empty search | `EmptyState`: search icon + hint | No matching city |

---

## 10. Assets

| Asset | Path | Used in |
|-------|------|---------|
| Logo | `assets/images/logo.png` (`AppAssets.logo`) | Splash |
