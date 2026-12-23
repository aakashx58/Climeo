import 'package:climeo/core/constants/app_icons.dart';
import 'package:climeo/core/constants/app_strings.dart';

/// A single onboarding slide.
class OnboardingSlide {
  final String title;
  final String subtitle;
  final List<List<dynamic>> icon;
  final int weatherCode;

  const OnboardingSlide({
    required this.title,
    required this.subtitle,
    required this.icon,
    this.weatherCode = 0,
  });
}

/// The three onboarding slides shown on first launch.
const List<OnboardingSlide> onboardingSlides = [
  OnboardingSlide(
    title: AppStrings.onboardingWeatherTitle,
    subtitle: AppStrings.onboardingWeatherSubtitle,
    icon: AppIcons.weatherSunny,
    weatherCode: 0,
  ),
  OnboardingSlide(
    title: AppStrings.onboardingThemeTitle,
    subtitle: AppStrings.onboardingThemeSubtitle,
    icon: AppIcons.moon,
    weatherCode: 3,
  ),
  OnboardingSlide(
    title: AppStrings.onboardingForecastTitle,
    subtitle: AppStrings.onboardingForecastSubtitle,
    icon: AppIcons.weatherRain,
    weatherCode: 61,
  ),
];
