import 'package:climeo/core/constants/app_colors.dart';
import 'package:climeo/core/constants/app_icons.dart';
import 'package:climeo/core/constants/app_spacing.dart';
import 'package:climeo/core/constants/app_strings.dart';
import 'package:climeo/core/constants/app_typography.dart';
import 'package:climeo/core/widgets/app_icon.dart';
import 'package:climeo/core/widgets/glass_container.dart';
import 'package:climeo/features/weather/domain/entities/weather_entity.dart';
import 'package:climeo/features/weather/domain/entities/weather_forecast.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// Hero weather card showing current conditions in a liquid glass container.
class WeatherCard extends StatelessWidget {
  final WeatherEntity weather;

  const WeatherCard({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    return GlassContainerPresets.strong(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.cardPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              weather.cityName,
              style: AppTypography.headlineMedium(context),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              AppStrings.lastUpdated,
              style: AppTypography.captionMedium(context),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.lg),
            AppIcon(
              AppIcons.weatherIconForCode(weather.weatherCode),
              size: AppSpacing.iconWeather,
              color: AppColor.of(context).weatherColor(weather.weatherCode),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              '${weather.temperature.toStringAsFixed(0)}°',
              style: AppTypography.displayLarge(context).copyWith(
                color: AppColor.of(context).weatherColor(weather.weatherCode),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              weather.condition,
              style: AppTypography.titleLarge(context),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

/// A single detail row showing label, icon, and value.
class DetailRow extends StatelessWidget {
  final String label;
  final String value;
  final List<List<dynamic>> icon;

  const DetailRow({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Row(
        children: [
          AppIcon(icon, size: AppSpacing.iconMd, color: AppColor.of(context).onSurfaceVariant),
          const SizedBox(width: AppSpacing.md),
          Text(
            label,
            style: AppTypography.bodyLarge(context),
          ),
          const Spacer(),
          Text(
            value,
            style: AppTypography.bodyLarge(context).copyWith(
              fontWeight: FontWeight.w600,
              color: AppColor.of(context).onSurface,
            ),
          ),
        ],
      ),
    );
  }
}

/// A single day's forecast card for the horizontal forecast list.
class ForecastCard extends StatelessWidget {
  final WeatherForecast forecast;
  final bool isSelected;

  const ForecastCard({
    super.key,
    required this.forecast,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return GlassContainerPresets.subtle(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.cardPaddingSm),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _dayName(forecast.date),
              style: AppTypography.labelLarge(context),
            ),
            const SizedBox(height: AppSpacing.sm),
            AppIcon(
              AppIcons.weatherIconForCode(forecast.weatherCode),
              size: AppSpacing.iconWeatherForecast,
              color: AppColor.of(context).weatherColor(forecast.weatherCode),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              '${forecast.maxTemp.toStringAsFixed(0)}° / ${forecast.minTemp.toStringAsFixed(0)}°',
              style: AppTypography.bodyMedium(context),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  String _dayName(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final target = DateTime(date.year, date.month, date.day);
      final difference = target.difference(today).inDays;

      if (difference == 0) return AppStrings.today;
      if (difference == 1) return AppStrings.tomorrow;
      final weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
      return weekdays[date.weekday - 1];
    } catch (_) {
      return dateString;
    }
  }
}

/// Error state widget with retry button.
class ErrorState extends StatelessWidget {
  final String message;
  final bool canRetry;
  final VoidCallback onRetry;

  const ErrorState({
    super.key,
    required this.message,
    this.canRetry = true,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GlassContainerPresets.subtle(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppIcon(
                AppIcons.alert,
                size: AppSpacing.iconXl,
                color: AppColor.of(context).error,
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                AppStrings.errorTitle,
                style: AppTypography.titleLarge(context),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                message,
                style: AppTypography.bodyMedium(context),
                textAlign: TextAlign.center,
              ),
              if (canRetry) ...[
                const SizedBox(height: AppSpacing.lg),
                CupertinoButton.filled(
                  onPressed: onRetry,
                  child: Text(AppStrings.retry),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Empty state widget for search or no data.
class EmptyState extends StatelessWidget {
  final String message;
  final List<List<dynamic>> icon;

  const EmptyState({
    super.key,
    required this.message,
    this.icon = AppIcons.search,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppIcon(
            icon,
            size: AppSpacing.iconXl,
            color: AppColor.of(context).onSurfaceVariant,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            message,
            style: AppTypography.titleLarge(context),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

/// Loading state with Cupertino activity indicator.
class LoadingState extends StatelessWidget {
  const LoadingState({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CupertinoActivityIndicator(),
    );
  }
}

/// Skeleton shimmer effect for loading content.
class WeatherSkeleton extends StatelessWidget {
  const WeatherSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassContainerPresets.strong(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.cardPadding),
        child: Column(
          children: [
            Container(
              height: 24,
              width: 120,
              color: AppColor.of(context).surfaceSecondary,
            ),
            const SizedBox(height: AppSpacing.lg),
            Container(
              height: 80,
              width: 80,
              color: AppColor.of(context).surfaceSecondary,
            ),
            const SizedBox(height: AppSpacing.md),
            Container(
              height: 24,
              width: 200,
              color: AppColor.of(context).surfaceSecondary,
            ),
          ],
        ),
      ),
    );
  }
}
