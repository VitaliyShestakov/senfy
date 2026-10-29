import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../localization.dart';
import '../theme/app_tokens.dart';

class AppNavigationItem<T extends Enum> {
  const AppNavigationItem({
    required this.value,
    required this.icon,
    required this.selectedIcon,
    required this.label,
  });

  final T value;
  final IconData icon;
  final IconData selectedIcon;
  final String label;
}

/// An even number of destinations with a separate action in the center.
class AppBottomNavigationBar<T extends Enum> extends StatelessWidget {
  const AppBottomNavigationBar({
    super.key,
    required this.items,
    required this.selected,
    required this.onSelected,
    required this.actionLabel,
    required this.onAction,
  }) : assert(items.length >= 2 && items.length % 2 == 0);

  final List<AppNavigationItem<T>> items;
  final T selected;
  final ValueChanged<T> onSelected;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final navigationTheme = context.theme.navigationBarTheme;
    final labelStyle = context.textTheme.labelSmall?.copyWith(
      height: 1.2,
      fontWeight: .w600,
    );
    final labelHeight = context.textScaler.scale(labelStyle?.fontSize ?? 11);
    final height = math.max(
      navigationTheme.height ?? 72,
      44 + labelHeight * 2.4,
    );
    final center = items.length ~/ 2;

    return Material(
      color: navigationTheme.backgroundColor ?? scheme.surface,
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: scheme.outlineVariant.withValues(alpha: .4),
            ),
          ),
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: height,
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: AppSizes.contentWidth,
                ),
                child: Row(
                  children: List<Widget>.generate(
                    items.length + 1,
                    (slot) {
                      if (slot == center) {
                        return Expanded(
                          child: Center(
                            child: IconButton.filled(
                              tooltip: actionLabel,
                              onPressed: onAction,
                              style: IconButton.styleFrom(
                                backgroundColor: scheme.primary,
                                foregroundColor: scheme.onPrimary,
                                highlightColor: AppColors.transparent,
                                splashFactory: NoSplash.splashFactory,
                                fixedSize: const Size(
                                  52,
                                  52,
                                ),
                                shape: const CircleBorder(),
                              ),
                              icon: const Icon(
                                Icons.add_rounded,
                                size: 30,
                              ),
                            ),
                          ),
                        );
                      }

                      final index = slot < center ? slot : slot - 1;
                      final item = items[index];
                      return Expanded(
                        child: _NavigationItem<T>(
                          item: item,
                          selected: item.value == selected,
                          labelStyle: labelStyle,
                          onTap: () => onSelected(item.value),
                        ),
                      );
                    },
                    growable: false,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavigationItem<T extends Enum> extends StatelessWidget {
  const _NavigationItem({
    required this.item,
    required this.selected,
    required this.labelStyle,
    required this.onTap,
  });

  final AppNavigationItem<T> item;
  final bool selected;
  final TextStyle? labelStyle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final foreground = selected ? scheme.primary : scheme.onSurfaceVariant;
    return Tooltip(
      message: item.label,
      excludeFromSemantics: true,
      child: Semantics(
        container: true,
        excludeSemantics: true,
        role: .tab,
        selected: selected,
        label: item.label,
        onTap: onTap,
        child: InkWell(
          onTap: onTap,
          splashFactory: NoSplash.splashFactory,
          highlightColor: AppColors.transparent,
          child: Padding(
            padding: const .symmetric(
              horizontal: AppSpacing.xs,
              vertical: 6,
            ),
            child: Column(
              mainAxisAlignment: .center,
              children: [
                Container(
                  width: 48,
                  height: 28,
                  decoration: BoxDecoration(
                    color: selected
                        ? context.theme.navigationBarTheme.indicatorColor ??
                              scheme.primary.withValues(alpha: .12)
                        : null,
                    borderRadius: .circular(AppRadii.control),
                  ),
                  child: Icon(
                    selected ? item.selectedIcon : item.icon,
                    color: foreground,
                    size: AppSizes.icon,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  item.label,
                  textAlign: .center,
                  maxLines: 2,
                  overflow: .ellipsis,
                  style: labelStyle?.copyWith(color: foreground),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
