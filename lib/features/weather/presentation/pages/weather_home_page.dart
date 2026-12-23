import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:climeo/core/constants/app_colors.dart';
import 'package:climeo/core/constants/app_icons.dart';
import 'package:climeo/core/constants/app_spacing.dart';
import 'package:climeo/core/constants/app_strings.dart';
import 'package:climeo/core/constants/app_typography.dart';
import 'package:climeo/core/di/injection_container.dart';
import 'package:climeo/core/widgets/app_icon.dart';
import 'package:climeo/core/widgets/glass_container.dart';
import 'package:climeo/features/weather/domain/entities/weather_entity.dart';
import 'package:climeo/features/weather/presentation/bloc/weather_bloc.dart';
import 'package:climeo/features/weather/presentation/widgets/weather_widgets.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Weather home page showing current weather for the default/stored city.
class WeatherHomePage extends StatefulWidget {
  const WeatherHomePage({super.key});

  @override
  State<WeatherHomePage> createState() => _WeatherHomePageState();
}

class _WeatherHomePageState extends State<WeatherHomePage> {
  late final WeatherBloc _bloc;

  /// Whether the last request was for the device location (for smart retry).
  bool _lastWasLocation = false;

  @override
  void initState() {
    super.initState();
    _bloc = sl<WeatherBloc>();
    _loadCity();
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  void _loadCity() {
    _lastWasLocation = false;
    _bloc.add(WeatherLoadRequested('London'));
  }

  void _loadLocation() {
    _lastWasLocation = true;
    _bloc.add(WeatherLocationRequested());
  }

  void _retry() {
    if (_lastWasLocation) {
      _loadLocation();
    } else {
      _loadCity();
    }
  }

  Future<void> _onRefresh() async {
    _retry();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WeatherBloc, WeatherState>(
      bloc: _bloc,
      builder: (context, state) {
        return CupertinoPageScaffold(
          backgroundColor: AppColor.of(context).background,
          navigationBar: CupertinoNavigationBar(
            leading: CupertinoButton(
              padding: EdgeInsets.zero,
              onPressed: _loadLocation,
              child: const AppIcon(AppIcons.location),
            ),
            middle: Text(
              AppStrings.appName,
              style: AppTypography.headlineMedium(context),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                CupertinoButton(
                  padding: EdgeInsets.zero,
                  onPressed: () => context.push('/weather/search'),
                  child: const AppIcon(AppIcons.search),
                ),
                const SizedBox(width: AppSpacing.md),
                CupertinoButton(
                  padding: EdgeInsets.zero,
                  onPressed: () => context.push('/settings'),
                  child: const AppIcon(AppIcons.settings),
                ),
              ],
            ),
          ),
          child: SafeArea(
            child: CustomScrollView(
              slivers: [
                CupertinoSliverRefreshControl(
                  onRefresh: _onRefresh,
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.pagePadding),
                    child: _buildBody(state),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBody(WeatherState state) {
    switch (state.runtimeType) {
      case WeatherLoading:
      case WeatherInitial:
        return const WeatherSkeleton();
      case WeatherLoaded:
        final weather = (state as WeatherLoaded).weather;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            WeatherCard(weather: weather),
            const SizedBox(height: AppSpacing.lg),
            _buildDetailGrid(context, weather),
            const SizedBox(height: AppSpacing.lg),
            _buildForecastSection(context, weather),
          ],
        );
      case WeatherError:
        final error = state as WeatherError;
        return ErrorState(
          message: error.message,
          canRetry: error.canRetry,
          onRetry: _retry,
        );
      default:
        return const WeatherSkeleton();
    }
  }

  Widget _buildDetailGrid(BuildContext context, WeatherEntity weather) {
    return GlassContainerPresets.subtle(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.cardPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Details',
              style: AppTypography.labelLarge(context),
            ),
            const SizedBox(height: AppSpacing.md),
            DetailRow(
              label: AppStrings.humidity,
              value: '${weather.humidity}%',
              icon: AppIcons.weatherHumidity,
            ),
            Divider(height: 1, color: AppColor.of(context).border),
            DetailRow(
              label: AppStrings.wind,
              value: '${weather.windSpeed.toStringAsFixed(0)} km/h',
              icon: AppIcons.weatherWind,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildForecastSection(BuildContext context, WeatherEntity weather) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.pagePadding),
          child: Text(
            AppStrings.threeDayForecast,
            style: AppTypography.headlineMedium(context),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        SizedBox(
          height: 120,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: weather.forecast.length,
            itemBuilder: (context, index) {
              final forecast = weather.forecast[index];
              return Container(
                width: 90,
                margin: EdgeInsets.only(
                  left: AppSpacing.pagePadding,
                  right: index == weather.forecast.length - 1
                      ? AppSpacing.pagePadding
                      : 0,
                ),
                child: ForecastCard(forecast: forecast),
              );
            },
          ),
        ),
      ],
    );
  }
}
