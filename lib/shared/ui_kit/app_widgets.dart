import 'package:flutter/material.dart';
import 'package:g1455/g1455.dart';

import '../localization.dart';
import '../theme/app_tokens.dart';
import '../theme/app_typography.dart';
import '../theme/glass_control_tokens.dart';
import '../theme/glass_navigation_tokens.dart';
import '../theme/neutral_surface_theme.dart';
import '../theme/snack_bar_motion_tokens.dart';
import 'animated_snack_bar.dart';
import 'delete_confirmation_dialog.dart';

class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.color,
    this.border,
    this.shadows = const [],
  });

  final Widget child;
  final EdgeInsets padding;
  final Color? color;
  final BorderSide? border;
  final List<BoxShadow> shadows;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      borderRadius: .circular(AppRadii.card),
      boxShadow: shadows,
    ),
    child: Material(
      color: color ?? context.colorScheme.surface,
      clipBehavior: .antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: .circular(AppRadii.card),
        side:
            border ??
            BorderSide(
              color: context.colorScheme.outlineVariant.withValues(alpha: .35),
            ),
      ),
      child: Padding(padding: padding, child: child),
    ),
  );
}

class AppSectionTitle extends StatelessWidget {
  const AppSectionTitle(this.title, {super.key, this.trailing});

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const .only(top: 24, bottom: 12),
    child: Row(
      children: [
        Expanded(child: Text(title, style: context.textTheme.titleMedium)),
        ?trailing,
      ],
    ),
  );
}

class AppEmptyState extends StatelessWidget {
  const AppEmptyState({
    super.key,
    required this.title,
    required this.message,
    this.action,
    this.icon = Icons.receipt_long_outlined,
  });

  final String title;
  final String message;
  final Widget? action;
  final IconData icon;

  @override
  Widget build(BuildContext context) => AppCard(
    child: SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisSize: .min,
        children: [
          const SizedBox(height: 16),
          Container(
            padding: const .all(20),
            decoration: BoxDecoration(
              color: AppColors.brand.withValues(alpha: .09),
              shape: .circle,
            ),
            child: Icon(icon, color: AppColors.brand, size: 36),
          ),
          const SizedBox(height: 18),
          Text(title, textAlign: .center, style: context.textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(
            message,
            textAlign: .center,
            style: TextStyle(color: context.colorScheme.onSurfaceVariant),
          ),
          if (action != null)
            Padding(padding: const .only(top: 18), child: action),
          const SizedBox(height: 16),
        ],
      ),
    ),
  );
}

enum AppConfirmationEmphasis { action, cancel }

Future<bool> showAppConfirmation(
  BuildContext context,
  String title,
  String body, {
  String? action,
  AppConfirmationEmphasis emphasis = .action,
}) async =>
    await showDialog<bool>(
      context: context,
      builder: (dialog) {
        if (emphasis == .cancel) {
          return Theme(
            data: AppNeutralSurfaceTheme.build(dialog.theme),
            child: AppDeleteConfirmationDialog(
              title: title,
              body: body,
              actionLabel: action ?? dialog.l10n.continueAction,
            ),
          );
        }
        return AlertDialog(
          title: Text(title),
          content: Text(body),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialog, false),
              child: Text(dialog.l10n.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialog, true),
              child: Text(action ?? dialog.l10n.continueAction),
            ),
          ],
        );
      },
    ) ??
    false;
void showAppMessage(BuildContext context, String text) =>
    ScaffoldMessenger.of(context).showSnackBar(
      AppAnimatedSnackBar(content: Text(text)),
      snackBarAnimationStyle: AppSnackBarMotion.style,
    );

class AppSheetBody extends StatelessWidget {
  const AppSheetBody({
    super.key,
    required this.child,
    this.header,
    this.footer,
  });

  final Widget child;
  final Widget? header;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final content = SingleChildScrollView(
      padding: const .fromLTRB(24, 12, 24, 24),
      child: child,
    );

    return Padding(
      padding: .only(bottom: context.viewInsets.bottom),
      child: SafeArea(
        child: header == null && footer == null
            ? content
            : Column(
                mainAxisSize: .min,
                children: [
                  if (header != null) ...[
                    Padding(
                      padding: const .symmetric(
                        horizontal: AppSpacing.xxl,
                        vertical: AppSpacing.md,
                      ),
                      child: header,
                    ),
                    const Divider(),
                  ],
                  Flexible(child: content),
                  if (footer != null) ...[
                    const Divider(),
                    Padding(
                      padding: const .symmetric(
                        horizontal: AppSpacing.xxl,
                        vertical: AppSpacing.sm,
                      ),
                      child: footer,
                    ),
                  ],
                ],
              ),
      ),
    );
  }
}

class AppPrimaryButton extends StatelessWidget {
  const AppPrimaryButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.style,
  }) : icon = null;

  const AppPrimaryButton.icon({
    super.key,
    required this.onPressed,
    required Widget label,
    required this.icon,
    this.style,
  }) : child = label;

  final VoidCallback? onPressed;
  final Widget child;
  final Widget? icon;
  final ButtonStyle? style;

  @override
  Widget build(BuildContext context) => icon == null
      ? FilledButton(onPressed: onPressed, style: style, child: child)
      : FilledButton.icon(
          onPressed: onPressed,
          style: style,
          icon: icon!,
          label: child,
        );
}

class AppSecondaryButton extends StatelessWidget {
  const AppSecondaryButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.style,
  }) : icon = null;

  const AppSecondaryButton.icon({
    super.key,
    required this.onPressed,
    required Widget label,
    required this.icon,
    this.style,
  }) : child = label;

  final VoidCallback? onPressed;
  final Widget child;
  final Widget? icon;
  final ButtonStyle? style;

  @override
  Widget build(BuildContext context) => icon == null
      ? OutlinedButton(onPressed: onPressed, style: style, child: child)
      : OutlinedButton.icon(
          onPressed: onPressed,
          style: style,
          icon: icon!,
          label: child,
        );
}

class AppTextButton extends StatelessWidget {
  const AppTextButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.style,
  }) : icon = null;

  const AppTextButton.icon({
    super.key,
    required this.onPressed,
    required Widget label,
    required this.icon,
    this.style,
  }) : child = label;

  final VoidCallback? onPressed;
  final Widget child;
  final Widget? icon;
  final ButtonStyle? style;

  @override
  Widget build(BuildContext context) => icon == null
      ? TextButton(onPressed: onPressed, style: style, child: child)
      : TextButton.icon(
          onPressed: onPressed,
          style: style,
          icon: icon!,
          label: child,
        );
}

class AppSegmentedControl<T> extends StatelessWidget {
  const AppSegmentedControl({
    super.key,
    required this.segments,
    required this.selected,
    this.onSelectionChanged,
  });

  final List<ButtonSegment<T>> segments;
  final Set<T> selected;
  final ValueChanged<Set<T>>? onSelectionChanged;

  @override
  Widget build(BuildContext context) {
    final selectedIndex = segments.indexWhere(
      (segment) => selected.contains(segment.value),
    );
    // Keep the existing contract for per-segment disabled states and selections
    // the single-selection glass control cannot express.
    if (segments.length < 2 ||
        selected.length != 1 ||
        selectedIndex < 0 ||
        segments.any((segment) => !segment.enabled)) {
      return SegmentedButton<T>(
        segments: segments,
        selected: selected,
        onSelectionChanged: onSelectionChanged,
        showSelectedIcon: false,
      );
    }
    final reducedMotion = AppGlassNavigationTokens.reduceMotionFor(context);
    return DefaultTextStyle(
      style: AppGlassControlTokens.labelFor(context),
      maxLines: 1,
      softWrap: false,
      child: IconTheme.merge(
        data: IconThemeData(
          size: AppGlassControlTokens.iconSize,
          color: context.colorScheme.onSurface,
        ),
        child: GlassSegmentedControl(
          key: reducedMotion ? ValueKey(selectedIndex) : null,
          trackColor: AppGlassControlTokens.trackFor(context),
          thumbColor: AppGlassControlTokens.thumbFor(context),
          dropMotion: reducedMotion ? GlassDropMotion.none : null,
          segments: List<Widget>.generate(segments.length, (index) {
            final segment = segments[index];
            final label = Padding(
              padding: const .symmetric(
                horizontal: AppGlassControlTokens.horizontalPadding,
              ),
              child: FittedBox(
                fit: .scaleDown,
                child: Row(
                  mainAxisSize: .min,
                  children: [
                    if (segment.icon case final icon?) ...[
                      icon,
                      const SizedBox(width: AppGlassControlTokens.labelGap),
                    ],
                    ?segment.label,
                  ],
                ),
              ),
            );
            final tooltip = segment.tooltip;
            return tooltip == null
                ? label
                : Tooltip(message: tooltip, child: label);
          }, growable: false),
          selectedIndex: selectedIndex,
          onSelected: onSelectionChanged == null
              ? null
              : (index) => onSelectionChanged!(<T>{segments[index].value}),
        ),
      ),
    );
  }
}

class AppTintedIcon extends StatelessWidget {
  const AppTintedIcon({
    super.key,
    required this.icon,
    required this.color,
    this.size = 44,
  });

  final IconData icon;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      color: color.withValues(alpha: .14),
      borderRadius: .circular(AppRadii.badge),
    ),
    child: Icon(icon, color: color, size: size * .5),
  );
}

class AppLoading extends StatelessWidget {
  const AppLoading({super.key});

  @override
  Widget build(BuildContext context) => Center(
    child: Semantics(
      label: context.l10n.loadingData,
      child: const CircularProgressIndicator(),
    ),
  );
}

class AppTextField extends TextField {
  const AppTextField({
    super.key,
    super.controller,
    super.focusNode,
    super.onChanged,
    super.decoration,
    super.enabled,
    super.keyboardType,
    super.textInputAction,
    super.autocorrect,
    super.inputFormatters,
    super.style,
    super.autofocus,
    super.maxLength,
    super.minLines,
    super.maxLines,
    super.textAlignVertical,
  });
}

class AppTextFormField extends TextFormField {
  AppTextFormField({
    super.key,
    super.controller,
    super.focusNode,
    super.onChanged,
    super.decoration,
    super.enabled,
    super.keyboardType,
    super.inputFormatters,
    super.style,
    super.autofocus,
    super.maxLength,
    super.minLines,
    super.maxLines,
    super.textAlignVertical,
    super.validator,
  });
}

class AppFloatingFieldLabel extends StatelessWidget {
  const AppFloatingFieldLabel({
    super.key,
    required this.text,
    required this.controller,
    required this.focusNode,
  });

  final String text;
  final TextEditingController controller;
  final FocusNode focusNode;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge([controller, focusNode]),
    builder: (context, _) => AnimatedSlide(
      offset: Offset(
        0,
        focusNode.hasFocus || controller.text.isNotEmpty ? -1 : 0,
      ),
      duration: kThemeAnimationDuration,
      child: Text(text),
    ),
  );
}

class AppBrandMark extends StatelessWidget {
  const AppBrandMark({super.key, this.size = 40});

  final double size;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: .circular(size * .3),
    child: Image.asset(
      'assets/brand/icon.png',
      width: size,
      height: size,
      semanticLabel: context.l10n.appName,
    ),
  );
}

class AppErrorState extends StatelessWidget {
  const AppErrorState({
    super.key,
    required this.title,
    required this.message,
    required this.onRetry,
  });

  final String title;
  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => AppEmptyState(
    icon: Icons.error_outline,
    title: title,
    message: message,
    action: AppPrimaryButton(
      onPressed: onRetry,
      child: Text(context.l10n.retry),
    ),
  );
}

/// Keeps long amounts readable without overflowing a compact summary.
class AppMoneyText extends StatelessWidget {
  const AppMoneyText(
    this.text, {
    super.key,
    this.style,
    this.textAlign = .start,
  });

  final String text;
  final TextStyle? style;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) => Text(
    text,
    textAlign: textAlign,
    softWrap: true,
    style: (style ?? context.textTheme.titleMedium)?.copyWith(
      fontFamily: AppTypography.family,
      letterSpacing: 0,
      fontFeatures: AppTypography.figures,
    ),
  );
}
