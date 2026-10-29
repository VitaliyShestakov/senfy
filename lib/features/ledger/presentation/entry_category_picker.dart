import 'package:cashify/shared/ui_kit/wrap_builder.dart';
import 'package:flutter/material.dart';

import '../../../shared/localization.dart';
import '../../../shared/theme/app_tokens.dart';
import '../domain/ledger.dart';
import 'category_visuals.dart';

class EntryCategoryPicker extends StatelessWidget {
  const EntryCategoryPicker({
    super.key,
    required this.categories,
    required this.selectedId,
    required this.enabled,
    required this.onSelected,
  });

  final List<Category> categories;
  final String? selectedId;
  final bool enabled;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final columns = constraints.maxWidth < 340 ? 3 : 4;
      final width = (constraints.maxWidth - (columns - 1) * 8) / columns;
      final scheme = context.colorScheme;

      return AppWrapBuilder(
        spacing: 8,
        runSpacing: 8,
        items: categories,
        itemBuilder: (context, category) => SizedBox(
          width: width,
          child: Semantics(
            selected: category.id == selectedId,
            child: InkWell(
              borderRadius: .circular(AppRadii.control),
              onTap: enabled ? () => onSelected(category.id) : null,
              child: Container(
                padding: const .symmetric(
                  horizontal: 4,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: category.id == selectedId
                      ? scheme.primary.withValues(alpha: .09)
                      : null,
                  borderRadius: .circular(AppRadii.control),
                  border: Border.all(
                    color: category.id == selectedId
                        ? scheme.primary
                        : scheme.outlineVariant.withValues(alpha: .5),
                  ),
                ),
                child: Column(
                  children: [
                    Icon(
                      categoryIcons[category.icon],
                      color: Color(category.color),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      category.label(context.l10n),
                      textAlign: .center,
                      style: context.textTheme.labelSmall,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    },
  );
}
