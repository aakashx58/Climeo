import 'package:climeo/core/constants/app_colors.dart';
import 'package:climeo/core/constants/app_icons.dart';
import 'package:climeo/core/constants/app_spacing.dart';
import 'package:climeo/core/constants/app_strings.dart';
import 'package:climeo/core/constants/app_typography.dart';
import 'package:climeo/core/widgets/app_icon.dart';
import 'package:climeo/features/weather/presentation/widgets/weather_widgets.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

/// City search page with search field and results list.
class WeatherSearchPage extends StatefulWidget {
  const WeatherSearchPage({super.key});

  @override
  State<WeatherSearchPage> createState() => _WeatherSearchPageState();
}

class _WeatherSearchPageState extends State<WeatherSearchPage> {
  final _searchController = TextEditingController();
  final List<String> _recentCities = [
    'London',
    'New York',
    'Tokyo',
    'Paris',
    'Sydney',
    'Dubai',
  ];
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<String> get _filteredCities {
    if (_searchQuery.isEmpty) return _recentCities;
    return _recentCities
        .where((city) => city.toLowerCase().contains(_searchQuery.toLowerCase()))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppColor.of(context).background,
      navigationBar: CupertinoNavigationBar(
        middle: Text(
          AppStrings.searchCity,
          style: AppTypography.headlineMedium(context),
        ),
        leading: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () => context.pop(),
          child: const Icon(CupertinoIcons.back),
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(AppSpacing.pagePadding),
              child: CupertinoSearchTextField(
                controller: _searchController,
                placeholder: AppStrings.searchPlaceholder,
                onChanged: (value) {
                  setState(() => _searchQuery = value);
                },
                onSubmitted: (value) {
                  if (value.trim().isNotEmpty) {
                    context.push('/weather/${value.trim()}');
                  }
                },
              ),
            ),
            Expanded(
              child: _filteredCities.isEmpty
                  ? EmptyState(
                      message: AppStrings.searchEmptyState,
                      icon: AppIcons.search,
                    )
                  : ListView.builder(
                      itemCount: _filteredCities.length,
                      itemBuilder: (context, index) {
                        final city = _filteredCities[index];
                        return CupertinoListTile(
                          leading: AppIcon(
                            AppIcons.location,
                            size: AppSpacing.iconMd,
                            color: AppColor.of(context).onSurfaceVariant,
                          ),
                          title: Text(
                            city,
                            style: AppTypography.bodyLarge(context),
                          ),
                          trailing: const Icon(
                            CupertinoIcons.forward,
                            size: 16,
                          ),
                          onTap: () {
                            context.push('/weather/$city');
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
