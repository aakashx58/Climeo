import 'package:go_router/go_router.dart';

import 'package:climeo/core/router/app_routes.dart';
import 'package:climeo/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:climeo/features/onboarding/presentation/pages/splash_page.dart';
import 'package:climeo/features/settings/presentation/pages/settings_page.dart';
import 'package:climeo/features/weather/presentation/pages/weather_city_page.dart';
import 'package:climeo/features/weather/presentation/pages/weather_home_page.dart';
import 'package:climeo/features/weather/presentation/pages/weather_search_page.dart';

/// App navigation graph.
///
/// Note: [AppRoutes.searchCity] must stay before `/weather/:city`,
/// otherwise `search` is captured as a city parameter.
final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.splash,
  routes: [
    GoRoute(
      path: AppRoutes.splash,
      builder: (context, state) => const SplashPage(),
    ),
    GoRoute(
      path: AppRoutes.onboarding,
      builder: (context, state) => const OnboardingPage(),
    ),
    GoRoute(
      path: AppRoutes.weather,
      builder: (context, state) => const WeatherHomePage(),
    ),
    GoRoute(
      path: AppRoutes.searchCity,
      builder: (context, state) => const WeatherSearchPage(),
    ),
    GoRoute(
      path: '/weather/:city',
      builder: (context, state) {
        final city = state.pathParameters['city'] ?? '';
        return WeatherCityPage(city: city);
      },
    ),
    GoRoute(
      path: AppRoutes.settings,
      builder: (context, state) => const SettingsPage(),
    ),
  ],
  redirect: (context, state) {
    if (state.uri.path == '/') return AppRoutes.splash;
    return null;
  },
);
