import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:climeo/core/constants/app_strings.dart';
import 'package:climeo/core/di/injection_container.dart';
import 'package:climeo/core/router/app_router.dart';
import 'package:climeo/core/theme/app_theme.dart';
import 'package:climeo/core/theme/theme_mode.dart' as theme_mode;
import 'package:climeo/features/settings/presentation/bloc/theme_bloc.dart';
import 'package:climeo/features/weather/presentation/bloc/weather_bloc.dart';

/// Root widget: responsive setup, global blocs, and the Cupertino theme.
class ClimeoApp extends StatelessWidget {
  const ClimeoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => sl<ThemeBloc>()..add(ThemeLoaded())),
            BlocProvider(create: (_) => sl<WeatherBloc>()),
          ],
          child: BlocBuilder<ThemeBloc, ThemeState>(
            builder: (context, themeState) {
              return CupertinoApp.router(
                title: AppStrings.appName,
                theme: AppTheme.themeData(_resolveThemeMode(themeState)),
                debugShowCheckedModeBanner: false,
                routerConfig: appRouter,
              );
            },
          ),
        );
      },
    );
  }

  theme_mode.ThemeMode _resolveThemeMode(ThemeState state) {
    if (state is ThemeLoadSuccess) return state.mode;
    if (state is ThemeChangeSuccess) return state.mode;
    return theme_mode.ThemeMode.system;
  }
}
