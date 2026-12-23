import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:climeo/core/constants/app_colors.dart';
import 'package:climeo/core/constants/app_keys.dart';
import 'package:climeo/core/constants/app_spacing.dart';
import 'package:climeo/core/constants/app_strings.dart';
import 'package:climeo/core/constants/app_typography.dart';
import 'package:climeo/core/di/injection_container.dart';
import 'package:climeo/core/router/app_routes.dart';
import 'package:climeo/core/widgets/app_icon.dart';
import 'package:climeo/core/widgets/glass_container.dart';
import 'package:climeo/features/onboarding/presentation/models/onboarding_slide.dart';

/// First-launch onboarding: three slides with skip.
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  int _current = 0;
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _completeOnboarding() async {
    try {
      final prefs = sl<SharedPreferences>();
      await prefs.setBool(AppKeys.hasSeenOnboarding, true);
    } catch (_) {
      // Proceed anyway; onboarding will simply show again next launch.
    }
    if (mounted) context.go(AppRoutes.weather);
  }

  void _next() {
    if (!_pageController.hasClients) return;
    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isLast = _current == onboardingSlides.length - 1;
    return CupertinoPageScaffold(
      backgroundColor: AppColor.of(context).background,
      child: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: CupertinoButton(
                padding: const EdgeInsets.all(AppSpacing.md),
                onPressed: _completeOnboarding,
                child: Text(AppStrings.skip),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: onboardingSlides.length,
                onPageChanged: (i) => setState(() => _current = i),
                itemBuilder: (_, i) => _buildSlide(onboardingSlides[i]),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                children: [
                  _buildDots(context),
                  SizedBox(height: AppSpacing.lg.h),
                  CupertinoButton.filled(
                    onPressed: isLast ? _completeOnboarding : _next,
                    child: Text(
                      isLast ? AppStrings.getStarted : AppStrings.next,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDots(BuildContext context) {
    final palette = AppColor.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        onboardingSlides.length,
        (i) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          height: 6.h,
          width: _current == i ? 24.w : 6.w,
          decoration: BoxDecoration(
            color: _current == i ? palette.brand : palette.border,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
      ),
    );
  }

  Widget _buildSlide(OnboardingSlide slide) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          GlassContainerPresets.strong(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: AppIcon(
                slide.icon,
                size: 72.sp,
                color: AppColor.of(context).weatherColor(slide.weatherCode),
              ),
            ),
          ),
          SizedBox(height: AppSpacing.xl.h),
          Text(
            slide.title,
            style: AppTypography.headlineMedium(context),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: AppSpacing.md.h),
          Text(
            slide.subtitle,
            style: AppTypography.bodyLarge(context),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
