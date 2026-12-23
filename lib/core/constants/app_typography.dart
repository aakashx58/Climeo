import 'package:climeo/core/constants/app_colors.dart';
import 'package:flutter/cupertino.dart';

/// All text styles for Climeo.
/// Reference these tokens instead of inline TextStyle literals.
/// Colors come from the active palette so text stays readable in light & dark.
class AppTypography {
  AppTypography._();

  static const String _fontFamily = '.SF Pro Text';

  // --- Display ---
  static TextStyle displayLarge(BuildContext context) => TextStyle(
    fontFamily: _fontFamily,
    fontSize: 72,
    fontWeight: FontWeight.w300,
    color: AppColor.of(context).onSurface,
    height: 1.0,
  );

  static TextStyle headlineMedium(BuildContext context) => TextStyle(
    fontFamily: _fontFamily,
    fontSize: 32,
    fontWeight: FontWeight.w600,
    color: AppColor.of(context).onSurface,
    height: 1.2,
  );

  static TextStyle titleLarge(BuildContext context) => TextStyle(
    fontFamily: _fontFamily,
    fontSize: 22,
    fontWeight: FontWeight.w500,
    color: AppColor.of(context).onSurface,
    height: 1.3,
  );

  static TextStyle bodyLarge(BuildContext context) => TextStyle(
    fontFamily: _fontFamily,
    fontSize: 17,
    fontWeight: FontWeight.w400,
    color: AppColor.of(context).onSurface,
    height: 1.4,
  );

  static TextStyle bodyMedium(BuildContext context) => TextStyle(
    fontFamily: _fontFamily,
    fontSize: 15,
    fontWeight: FontWeight.w400,
    color: AppColor.of(context).onSurfaceVariant,
    height: 1.4,
  );

  static TextStyle labelLarge(BuildContext context) => TextStyle(
    fontFamily: _fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColor.of(context).onSurfaceVariant,
    height: 1.4,
  );

  static TextStyle captionMedium(BuildContext context) => TextStyle(
    fontFamily: _fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColor.of(context).onSurfaceVariant,
    height: 1.4,
  );
}
