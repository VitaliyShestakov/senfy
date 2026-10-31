import 'package:cashify/features/settings/domain/app_settings.dart';
import 'package:cashify/l10n/generated/app_localizations.dart';
import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:cashify/shared/theme/foundations/neutral_surface_theme.dart';
import 'package:cashify/shared/ui_kit/buttons/app_text_button.dart';
import 'package:flutter/material.dart';

extension ThemePreferenceVisuals on AppThemePreference {
  String label(AppLocalizations strings) => switch (this) {
    .system => strings.system,
    .light => strings.light,
    .dark => strings.dark,
  };

  IconData get icon => switch (this) {
    .system => Icons.brightness_auto_outlined,
    .light => Icons.light_mode_outlined,
    .dark => Icons.dark_mode_outlined,
  };
}

class ThemePreferenceDialog extends StatelessWidget {
  const ThemePreferenceDialog({super.key, required this.selected});

  final AppThemePreference selected;

  @override
  Widget build(BuildContext context) => Theme(
    data: AppNeutralSurfaceTheme.build(context.theme),
    child: _ThemePreferenceDialogContent(selected: selected),
  );
}

class _ThemeOption extends StatelessWidget {
  const _ThemeOption({
    required this.preference,
    required this.selected,
    required this.onTap,
  });

  final AppThemePreference preference;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Semantics(
      selected: selected,
      child: Material(
        color: selected ? scheme.surface : scheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: .circular(AppRadii.control),
          side: BorderSide(
            color: selected ? scheme.primary : scheme.outlineVariant,
            width: selected ? 1.5 : 1,
          ),
        ),
        clipBehavior: .antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const .all(AppSpacing.md),
            child: Row(
              children: [
                _ThemePreview(preference: preference),
                const SizedBox(width: AppSpacing.md),
                Icon(preference.icon, size: 20),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    preference.label(context.l10n),
                    style: context.textTheme.titleSmall,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Icon(
                  selected
                      ? Icons.radio_button_checked_rounded
                      : Icons.radio_button_off_rounded,
                  color: selected ? scheme.primary : scheme.onSurfaceVariant,
                  size: 22,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ThemePreview extends StatelessWidget {
  const _ThemePreview({required this.preference});

  final AppThemePreference preference;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: ClipRRect(
      borderRadius: .circular(AppRadii.badge),
      child: SizedBox(
        width: 48,
        height: 48,
        child: Row(
          children: [
            if (preference != .dark)
              const Expanded(child: _PreviewSurface(dark: false)),
            if (preference != .light)
              const Expanded(child: _PreviewSurface(dark: true)),
          ],
        ),
      ),
    ),
  );
}

class _PreviewSurface extends StatelessWidget {
  const _PreviewSurface({required this.dark});

  final bool dark;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: dark ? AppColors.backgroundDark : AppColors.backgroundLight,
    child: Padding(
      padding: const .all(5),
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          Container(
            height: 5,
            decoration: BoxDecoration(
              color: dark ? AppColors.primaryDark : AppColors.brand,
              borderRadius: .circular(2),
            ),
          ),
          const SizedBox(height: 5),
          Expanded(
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: dark ? AppColors.surfaceDark : AppColors.surfaceLight,
                borderRadius: .circular(3),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

class _ThemePreferenceDialogContent extends StatelessWidget {
  const _ThemePreferenceDialogContent({required this.selected});

  final AppThemePreference selected;

  @override
  Widget build(BuildContext context) => AlertDialog(
    backgroundColor: context.colorScheme.surface,
    surfaceTintColor: AppColors.transparent,
    title: Text(context.l10n.appearance),
    contentPadding: const .fromLTRB(16, 16, 16, 8),
    content: SizedBox(
      width: 360,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: .min,
          children: [
            ...List<Widget>.generate((AppThemePreference.values).length, (
              index,
            ) {
              final preference = (AppThemePreference.values).elementAt(index);
              return Padding(
                padding: const .only(bottom: AppSpacing.sm),
                child: _ThemeOption(
                  preference: preference,
                  selected: preference == selected,
                  onTap: () => Navigator.pop(context, preference),
                ),
              );
            }, growable: false),
          ],
        ),
      ),
    ),
    actions: [
      AppTextButton(
        onPressed: () => Navigator.pop(context),
        child: Text(context.l10n.cancel),
      ),
    ],
  );
}
