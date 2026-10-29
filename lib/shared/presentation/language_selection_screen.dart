import 'package:flutter/material.dart';

import '../../core/app_language.dart';
import '../localization.dart';
import '../ui_kit/preference_badge.dart';
import '../ui_kit/preference_option.dart';
import '../ui_kit/preference_selection_screen.dart';

class LanguageSelectionScreen extends StatelessWidget {
  const LanguageSelectionScreen({super.key, required this.selected});

  final AppLanguage selected;

  @override
  Widget build(BuildContext context) =>
      AppPreferenceSelectionScreen<AppLanguage>(
        title: context.l10n.language,
        currentLabel: context.l10n.currentLanguage,
        searchHint: context.l10n.searchLanguages,
        emptyTitle: context.l10n.noMatchingLanguages,
        emptyMessage: context.l10n.tryAnotherLanguageQuery,
        selected: selected,
        options: List<AppPreferenceOption<AppLanguage>>.generate(
          supportedAppLanguages.length,
          (index) {
            final language = supportedAppLanguages[index];
            return .new(
              value: language,
              title: language.label(context.l10n),
              leading: AppLanguageBadge(language: language),
              searchText: '${language.code} ${language.name}',
            );
          },
          growable: false,
        ),
      );
}
