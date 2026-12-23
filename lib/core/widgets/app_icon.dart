import 'package:flutter/cupertino.dart';
import 'package:hugeicons/hugeicons.dart';

/// Renders a HugeIcons icon (JSON path data) as a widget.
///
/// Use with icon data from [AppIcons]:
/// ```dart
/// AppIcon(AppIcons.weatherSunny, size: 32, color: AppColors.brand(context))
/// ```
class AppIcon extends StatelessWidget {
  final List<List<dynamic>> icon;
  final double size;
  final Color? color;
  final double? strokeWidth;

  const AppIcon(
    this.icon, {
    super.key,
    this.size = 24,
    this.color,
    this.strokeWidth,
  });

  @override
  Widget build(BuildContext context) {
    return HugeIcon(
      icon: icon,
      size: size,
      color: color,
      strokeWidth: strokeWidth,
    );
  }
}
