import 'package:flutter/material.dart';

import '../../../core/app_language.dart';
import '../../../shared/localization.dart';
import '../../../shared/theme/app_tokens.dart';
import '../../../shared/ui_kit/app_widgets.dart';

extension LanguagePreferenceVisuals on AppLanguage {
  String get flag => switch (this) {
    .russian => '🇷🇺',
    .english => '🇺🇸',
  };
}

class LanguagePreferenceDialog extends StatelessWidget {
  const LanguagePreferenceDialog({
    super.key,
    required this.selected,
  });

  final AppLanguage selected;

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(context.l10n.language),
    contentPadding: const .fromLTRB(
      16,
      16,
      16,
      8,
    ),
    content: SizedBox(
      width: 360,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: .min,
          children: List<Widget>.generate(
            AppLanguage.values.length,
            (index) {
              final language = AppLanguage.values[index];
              return Padding(
                padding: const .only(bottom: AppSpacing.sm),
                child: _LanguageOption(
                  language: language,
                  selected: language == selected,
                  onTap: () => Navigator.pop(context, language),
                ),
              );
            },
            growable: false,
          ),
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

class _LanguageOption extends StatelessWidget {
  const _LanguageOption({
    required this.language,
    required this.selected,
    required this.onTap,
  });

  final AppLanguage language;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Semantics(
      selected: selected,
      child: Material(
        color: selected
            ? scheme.primary.withValues(alpha: .06)
            : scheme.surface,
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
                ExcludeSemantics(
                  child: Container(
                    width: 44,
                    height: 44,
                    padding: const .all(AppSpacing.sm),
                    decoration: BoxDecoration(
                      color: scheme.surfaceContainerLow,
                      borderRadius: .circular(AppRadii.badge),
                    ),
                    child: FittedBox(
                      fit: .scaleDown,
                      child: Text(
                        language.flag,
                        style: const TextStyle(
                          fontSize: 28,
                          height: 1,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Text(
                    language.nativeName,
                    style: context.textTheme.titleMedium,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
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
