import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:climeo/core/constants/app_assets.dart';
import 'package:climeo/core/constants/app_colors.dart';
import 'package:climeo/core/constants/app_keys.dart';
import 'package:climeo/core/constants/app_spacing.dart';
import 'package:climeo/core/constants/app_strings.dart';
import 'package:climeo/core/constants/app_typography.dart';
import 'package:climeo/core/di/injection_container.dart';
import 'package:climeo/core/router/app_routes.dart';

/// Branded splash that routes to onboarding (first launch) or weather.
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  static const _splashDelay = Duration(seconds: 2);

  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(_splashDelay, _routeAfterDelay);
  }

  void _routeAfterDelay() {
    if (!mounted) return;
    try {
      final prefs = sl<SharedPreferences>();
      final seen = prefs.getBool(AppKeys.hasSeenOnboarding) ?? false;
      context.go(seen ? AppRoutes.weather : AppRoutes.onboarding);
    } catch (_) {
      // Never block the user on the splash if storage fails.
      if (mounted) context.go(AppRoutes.weather);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppColor.of(context).background,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              AppAssets.logo,
              width: 120.sp,
              height: 120.sp,
              fit: BoxFit.contain,
            ),
            SizedBox(height: AppSpacing.lg.h),
            Text(
              AppStrings.appName,
              style: AppTypography.headlineMedium(context),
            ),
          ],
        ),
      ),
    );
  }
}
