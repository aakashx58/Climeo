import 'package:climeo/core/constants/app_colors.dart';
import 'package:climeo/core/constants/app_icons.dart';
import 'package:climeo/core/constants/app_spacing.dart';
import 'package:climeo/core/constants/app_strings.dart';
import 'package:climeo/core/constants/app_typography.dart';
import 'package:climeo/core/theme/theme_mode.dart';
import 'package:climeo/core/widgets/app_icon.dart';
import 'package:climeo/core/widgets/glass_container.dart';
import 'package:climeo/features/settings/presentation/bloc/theme_bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// Settings page: theme selection (light/dark/system) and app info.
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppColor.of(context).background,
      navigationBar: CupertinoNavigationBar(
        middle: Text(
          AppStrings.settings,
          style: AppTypography.headlineMedium(context),
        ),
        leading: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () => context.pop(),
          child: const Icon(CupertinoIcons.back),
        ),
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.pagePadding),
          children: [
            Text(AppStrings.appearance, style: AppTypography.labelLarge(context)),
            const SizedBox(height: AppSpacing.sm),
            _AppearanceSection(),
            const SizedBox(height: AppSpacing.lg),
            Text(AppStrings.about, style: AppTypography.labelLarge(context)),
            const SizedBox(height: AppSpacing.sm),
            _AboutSection(),
          ],
        ),
      ),
    );
  }
}

class _AppearanceSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GlassContainerPresets.subtle(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.cardPadding),
        child: BlocBuilder<ThemeBloc, ThemeState>(
          builder: (context, state) {
            final currentMode = _currentMode(state);
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CupertinoSlidingSegmentedControl<ThemeMode>(
                  groupValue: currentMode,
                  backgroundColor: AppColor.of(context).surfaceSecondary,
                  onValueChanged: (mode) {
                    if (mode != null && mode != currentMode) {
                      context.read<ThemeBloc>().add(ThemeModeChanged(mode));
                    }
                  },
                  children: {
                    ThemeMode.light: _segment(context, AppIcons.sun, AppStrings.themeLight),
                    ThemeMode.dark: _segment(context, AppIcons.moon, AppStrings.themeDark),
                    ThemeMode.system: _segment(context, AppIcons.settings, AppStrings.themeSystem),
                  },
                ),
                if (state is ThemeFailure) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    state.message,
                    style: AppTypography.captionMedium(context).copyWith(
                      color: AppColor.of(context).error,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _segment(BuildContext context, List<List<dynamic>> icon, String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppIcon(icon, size: AppSpacing.iconSm, color: AppColor.of(context).onSurface),
          const SizedBox(width: AppSpacing.xs),
          Text(label, style: AppTypography.captionMedium(context)),
        ],
      ),
    );
  }

  ThemeMode _currentMode(ThemeState state) {
    if (state is ThemeLoadSuccess) return state.mode;
    if (state is ThemeChangeSuccess) return state.mode;
    return ThemeMode.system;
  }
}

class _AboutSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GlassContainerPresets.subtle(
      child: Column(
        children: [
          _InfoRow(
            label: AppStrings.appVersion,
            value: AppStrings.appVersionValue,
            icon: AppIcons.thermometer,
          ),
          _separator(context),
          _InfoRow(
            label: AppStrings.privacyPolicy,
            icon: AppIcons.alert,
            onTap: () => _showInfoDialog(
              context,
              title: AppStrings.privacyPolicy,
              content: AppStrings.privacyPolicyContent,
            ),
          ),
          _separator(context),
          _InfoRow(
            label: AppStrings.termsOfService,
            icon: AppIcons.alert,
            onTap: () => _showInfoDialog(
              context,
              title: AppStrings.termsOfService,
              content: AppStrings.termsOfServiceContent,
            ),
          ),
        ],
      ),
    );
  }

  Widget _separator(BuildContext context) {
    return Container(height: 1, color: AppColor.of(context).border);
  }

  void _showInfoDialog(BuildContext context, {required String title, required String content}) {
    showCupertinoDialog<void>(
      context: context,
      builder: (dialogContext) => CupertinoAlertDialog(
        title: Text(title),
        content: Text(content),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text(AppStrings.close),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String? value;
  final List<List<dynamic>> icon;
  final VoidCallback? onTap;

  const _InfoRow({
    required this.label,
    required this.icon,
    this.value,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.cardPadding,
          vertical: AppSpacing.md,
        ),
        child: Row(
          children: [
            AppIcon(icon, size: AppSpacing.iconMd, color: AppColor.of(context).onSurfaceVariant),
            const SizedBox(width: AppSpacing.md),
            Text(label, style: AppTypography.bodyLarge(context)),
            const Spacer(),
            if (value != null)
              Text(
                value!,
                style: AppTypography.bodyMedium(context),
              ),
            if (onTap != null)
              Icon(
                CupertinoIcons.forward,
                size: AppSpacing.iconSm,
                color: AppColor.of(context).onSurfaceVariant,
              ),
          ],
        ),
      ),
    );
  }
}
