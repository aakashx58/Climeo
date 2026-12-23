import 'dart:ui';

import 'package:climeo/core/constants/app_colors.dart';
import 'package:climeo/core/constants/app_spacing.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// A reusable "liquid glass" / frosted glass container.
///
/// Works identically on Android and iOS using Flutter's built-in
/// [BackdropFilter] + [ImageFilter.blur]. No external package required.
class GlassContainer extends StatelessWidget {
  /// The child widget to render inside the glass effect.
  final Widget child;

  /// Blur strength (higher = more frosted). Default 20 for strong liquid glass.
  final double blurSigma;

  /// Background color opacity (0.0–1.0). Default 0.12 for subtle glass.
  final double opacity;

  /// Border color opacity. Default 0.18 for a thin glass rim.
  final double borderOpacity;

  /// Border width. Default 1.0.
  final double borderWidth;

  /// Border radius. Default [AppSpacing.borderRadius].
  final double borderRadius;

  /// Gradient tint. Default subtle white/transparent gradient.
  final Gradient? gradient;

  /// Whether to apply a slight inner shadow (simulated via border + gradient).
  final bool elevated;

  const GlassContainer({
    super.key,
    required this.child,
    this.blurSigma = 20.0,
    this.opacity = 0.12,
    this.borderOpacity = 0.18,
    this.borderWidth = 1.0,
    this.borderRadius = AppSpacing.borderRadius,
    this.gradient,
    this.elevated = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = CupertinoTheme.of(context).brightness == Brightness.dark;

    final baseColor = AppColor.of(context).surface;

    final borderColor = isDark
        ? Colors.white.withValues(alpha: borderOpacity * 0.6)
        : Colors.black.withValues(alpha: borderOpacity * 0.3);

    final gradientEffect = gradient ??
        LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withValues(alpha: isDark ? 0.10 : 0.25),
            Colors.white.withValues(alpha: isDark ? 0.02 : 0.08),
          ],
          stops: const [0.0, 1.0],
        );

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
        child: Container(
          decoration: BoxDecoration(
            color: baseColor.withValues(alpha: opacity),
            borderRadius: BorderRadius.circular(borderRadius),
            border: Border.all(
              color: borderColor,
              width: borderWidth,
            ),
            gradient: gradientEffect,
            boxShadow: elevated
                ? [
                    BoxShadow(
                      color: Colors.black.withValues(
                        alpha: isDark ? 0.35 : 0.08,
                      ),
                      blurRadius: 24,
                      offset: const Offset(0, 12),
                    ),
                  ]
                : null,
          ),
          child: child,
        ),
      ),
    );
  }
}

/// Convenience shortcuts for common glass variants.
class GlassContainerPresets {
  GlassContainerPresets._();

  /// Strong liquid glass (heavy blur, prominent rim) — good for hero cards.
  static Widget strong({
    double borderRadius = AppSpacing.borderRadiusXL,
    bool elevated = true,
    required Widget child,
  }) {
    return GlassContainer(
      blurSigma: 28.0,
      opacity: 0.16,
      borderOpacity: 0.22,
      borderWidth: 1.5,
      borderRadius: borderRadius,
      elevated: elevated,
      child: child,
    );
  }

  /// Subtle glass (light blur, thin rim) — good for side panels / sheets.
  static Widget subtle({
    double borderRadius = AppSpacing.borderRadius,
    required Widget child,
  }) {
    return GlassContainer(
      blurSigma: 14.0,
      opacity: 0.08,
      borderOpacity: 0.12,
      borderWidth: 1.0,
      borderRadius: borderRadius,
      child: child,
    );
  }

  /// Ultra-thin glass for pill-shaped chips / toggles.
  static Widget pill({
    required Widget child,
  }) {
    return GlassContainer(
      blurSigma: 16.0,
      opacity: 0.14,
      borderOpacity: 0.20,
      borderWidth: 1.0,
      borderRadius: 999.0,
      child: child,
    );
  }
}
