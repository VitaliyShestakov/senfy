import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:cashify/shared/ui_kit/layout/app_card.dart';
import 'package:cashify/shared/ui_kit/layout/tinted_icon.dart';
import 'package:flutter/material.dart';

class AppSettingsTile extends StatelessWidget {
  const AppSettingsTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.contentPadding = const .symmetric(horizontal: AppSpacing.lg),
    this.borderRadius = const .all(.circular(AppRadii.card)),
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry contentPadding;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) => ListTile(
    enabled: onTap != null,
    minTileHeight: 64,
    minVerticalPadding: AppSpacing.sm,
    minLeadingWidth: 32,
    horizontalTitleGap: AppSpacing.md,
    contentPadding: contentPadding,
    shape: RoundedRectangleBorder(borderRadius: borderRadius),
    leading: AppTintedIcon(
      icon: icon,
      color: onTap == null
          ? context.theme.disabledColor
          : context.colorScheme.primary,
      size: 32,
    ),
    title: Text(title),
    subtitle: Text(subtitle),
    trailing: const Icon(Icons.chevron_right_rounded, size: 20),
    onTap: onTap,
  );
}

class AppSettingsItem {
  const AppSettingsItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;
}

/// The card owns the clipping; all item spacing is inside the tappable rows.
class AppSettingsGroup extends StatelessWidget {
  const AppSettingsGroup({super.key, required this.items});

  final List<AppSettingsItem> items;

  @override
  Widget build(BuildContext context) => AppCard(
    padding: .zero,
    child: Column(
      crossAxisAlignment: .stretch,
      children: List<Widget>.generate(items.length, (index) {
        final item = items[index];
        final first = index == 0;
        final last = index == items.length - 1;
        return AppSettingsTile(
          icon: item.icon,
          title: item.title,
          subtitle: item.subtitle,
          onTap: item.onTap,
          contentPadding: .fromLTRB(
            AppSpacing.lg,
            first ? AppSpacing.sm : 0,
            AppSpacing.lg,
            last ? AppSpacing.sm : 0,
          ),
          borderRadius: .vertical(
            top: first ? const .circular(AppRadii.card) : .zero,
            bottom: last ? const .circular(AppRadii.card) : .zero,
          ),
        );
      }, growable: false),
    ),
  );
}
