import 'dart:async';

import 'package:cashify/shared/theme/components/preference_dropdown_tokens.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:cashify/shared/ui_kit/layout/app_card.dart';
import 'package:cashify/shared/ui_kit/selection/preference_field.dart';
import 'package:cashify/shared/ui_kit/selection/preference_option.dart';
import 'package:cashify/shared/ui_kit/selection/selection_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Expands in the page below its field, using exactly the same available width.
/// A bounded inner list avoids covering the page with a platform popup route.
class AppPreferenceDropdown<T extends Enum> extends StatefulWidget {
  const AppPreferenceDropdown({
    super.key,
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
  });

  final String label;
  final T value;
  final List<AppPreferenceOption<T>> options;
  final ValueChanged<T>? onChanged;

  @override
  State<AppPreferenceDropdown<T>> createState() =>
      _AppPreferenceDropdownState<T>();
}

class _AppPreferenceDropdownState<T extends Enum>
    extends State<AppPreferenceDropdown<T>> {
  final GlobalKey<State<StatefulWidget>> _anchor = .new();
  final ScrollController _scroll = .new(keepScrollOffset: false);
  bool _expanded = false;

  @override
  void didUpdateWidget(AppPreferenceDropdown<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value || widget.onChanged == null) {
      _expanded = false;
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _toggle() {
    if (widget.onChanged == null) {
      return;
    }
    setState(() => _expanded = !_expanded);
    if (_expanded && MediaQuery.disableAnimationsOf(context)) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _ensureVisible());
    }
  }

  void _close() {
    if (_expanded && mounted) {
      setState(() => _expanded = false);
    }
  }

  void _select(T value) {
    if (widget.onChanged == null) {
      return;
    }
    _close();
    if (value != widget.value) {
      widget.onChanged?.call(value);
    }
  }

  void _ensureVisible() {
    if (!mounted || !_expanded) {
      return;
    }
    final anchor = _anchor.currentContext;
    if (anchor != null) {
      unawaited(
        Scrollable.ensureVisible(
          anchor,
          alignment: 1,
          alignmentPolicy: .keepVisibleAtEnd,
          duration: MediaQuery.disableAnimationsOf(context)
              ? Duration.zero
              : AppPreferenceDropdownTokens.duration,
          curve: Curves.easeOutCubic,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final selected = widget.options.firstWhere(
      (option) => option.value == widget.value,
    );
    return PopScope<Object?>(
      canPop: !_expanded,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          _close();
        }
      },
      child: TapRegion(
        onTapOutside: (_) => _close(),
        child: CallbackShortcuts(
          bindings: <ShortcutActivator, VoidCallback>{
            const SingleActivator(LogicalKeyboardKey.escape): _close,
          },
          child: AnimatedSize(
            alignment: .topCenter,
            duration: MediaQuery.disableAnimationsOf(context)
                ? Duration.zero
                : AppPreferenceDropdownTokens.duration,
            curve: Curves.easeOutCubic,
            onEnd: _ensureVisible,
            child: Column(
              key: _anchor,
              crossAxisAlignment: .stretch,
              mainAxisSize: .min,
              children: [
                AppPreferenceField(
                  label: widget.label,
                  value: selected.title,
                  leading: selected.leading,
                  expanded: _expanded,
                  mode: .dropdown,
                  onTap: widget.onChanged == null ? null : _toggle,
                ),
                if (_expanded) ...[
                  const SizedBox(height: AppSpacing.sm),
                  AppCard(
                    padding: .zero,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxHeight: AppPreferenceDropdownTokens.menuMaxHeight,
                      ),
                      child: FocusTraversalGroup(
                        child: Scrollbar(
                          controller: _scroll,
                          thumbVisibility: true,
                          child: ListView.builder(
                            controller: _scroll,
                            primary: false,
                            shrinkWrap: true,
                            padding: const .symmetric(vertical: AppSpacing.xs),
                            itemCount: widget.options.length,
                            itemBuilder: (context, index) {
                              final option = widget.options[index];
                              return AppSelectionTile(
                                leading: option.leading,
                                title: option.title,
                                titleStyle:
                                    AppPreferenceDropdownTokens.textStyleFor(
                                      context,
                                    ),
                                selected: option.value == widget.value,
                                onTap: () => _select(option.value),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
