import 'package:flutter/material.dart';
import 'package:g1455/g1455.dart';

import '../theme/app_tokens.dart';
import '../theme/glass_navigation_tokens.dart';
import '../theme/premium_glass_tokens.dart';
import 'premium_spark.dart';

export '../theme/premium_glass_tokens.dart' show PremiumGlassVariant;

/// A dense light or graphite Premium surface with a restrained gold outline.
class AppPremiumGlassButton extends StatefulWidget {
  const AppPremiumGlassButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = .action,
    this.subtitle,
    this.semanticLabel,
    this.icon,
    this.trailingIcon = Icons.chevron_right_rounded,
  });

  final String label;
  final VoidCallback onPressed;
  final PremiumGlassVariant variant;
  final String? subtitle;
  final String? semanticLabel;
  final IconData? icon;
  final IconData? trailingIcon;

  @override
  State<AppPremiumGlassButton> createState() => _AppPremiumGlassButtonState();
}

class _AppPremiumGlassButtonState extends State<AppPremiumGlassButton> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed != value) {
      setState(() => _pressed = value);
    }
  }

  @override
  Widget build(BuildContext context) {
    final variant = widget.variant;
    final radius = AppPremiumGlassTokens.radiusFor(variant);
    final highContrast = MediaQuery.highContrastOf(context);
    final reduceMotion = AppGlassNavigationTokens.reduceMotionFor(context);
    final content = ConstrainedBox(
      constraints: BoxConstraints(
        minHeight: AppPremiumGlassTokens.heightFor(variant),
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: radius,
          color: AppPremiumGlassTokens.backgroundFor(context, variant),
          border: Border.all(
            color: AppPremiumGlassTokens.outlineFor(context),
            width: AppPremiumGlassTokens.outlineWidthFor(context),
          ),
          gradient: highContrast
              ? null
              : AppPremiumGlassTokens.sheenFor(context, variant),
        ),
        child: Padding(
          padding: AppPremiumGlassTokens.paddingFor(variant),
          child: _content(context),
        ),
      ),
    );
    final subtitle = widget.subtitle;
    final semanticLabel =
        widget.semanticLabel ??
        (subtitle == null ? widget.label : '${widget.label} · $subtitle');
    final button = highContrast
        ? Semantics(
            button: true,
            label: semanticLabel,
            onTap: widget.onPressed,
            child: ExcludeSemantics(
              child: Material(
                color: AppColors.transparent,
                borderRadius: radius,
                clipBehavior: .antiAlias,
                child: InkWell(
                  onTap: widget.onPressed,
                  excludeFromSemantics: true,
                  child: content,
                ),
              ),
            ),
          )
        : GlassButton(
            onPressed: widget.onPressed,
            semanticLabel: semanticLabel,
            borderRadius: radius,
            finish: AppPremiumGlassTokens.finishFor(context, variant),
            pressedOverlay: AppPremiumGlassTokens.pressedOverlayFor(context),
            padding: .zero,
            minSize: Size(0, AppPremiumGlassTokens.heightFor(variant)),
            child: content,
          );
    return Listener(
      onPointerDown: (_) => _setPressed(true),
      onPointerUp: (_) => _setPressed(false),
      onPointerCancel: (_) => _setPressed(false),
      child: AnimatedScale(
        scale: _pressed && !reduceMotion
            ? AppPremiumGlassTokens.pressedScale
            : 1,
        duration: reduceMotion
            ? Duration.zero
            : AppPremiumGlassTokens.pressDuration,
        curve: Curves.easeOutCubic,
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: radius,
            boxShadow: AppPremiumGlassTokens.shadowsFor(context),
          ),
          child: button,
        ),
      ),
    );
  }

  Widget _content(BuildContext context) {
    final variant = widget.variant;
    final trailing = widget.trailingIcon;
    final showLeading = variant != .action || widget.icon != null;
    final label = _label(context);
    return Row(
      mainAxisSize: variant == .badge ? .min : .max,
      mainAxisAlignment: variant == .action ? .center : .start,
      children: [
        if (showLeading) ...[
          _leading(context),
          if (variant == .card) ...[
            const SizedBox(width: AppSpacing.lg),
            SizedBox(
              height: AppPremiumGlassTokens.bannerSeparatorHeight,
              child: VerticalDivider(
                width: 1,
                color: AppPremiumGlassTokens.dividerFor(context),
              ),
            ),
            const SizedBox(width: AppSpacing.lg),
          ] else
            SizedBox(width: AppPremiumGlassTokens.gapFor(variant)),
        ],
        if (variant == .card)
          Expanded(child: label)
        else
          Flexible(child: label),
        if (trailing != null) ...[
          SizedBox(width: AppPremiumGlassTokens.gapFor(variant)),
          ExcludeSemantics(
            child: Icon(
              trailing,
              color: variant == .action
                  ? AppPremiumGlassTokens.foregroundFor(context, variant)
                  : AppPremiumGlassTokens.goldFor(context),
              size: AppPremiumGlassTokens.arrowSize,
            ),
          ),
        ],
      ],
    );
  }

  Widget _leading(BuildContext context) {
    final icon = widget.icon;
    final color = widget.variant == .action
        ? AppPremiumGlassTokens.foregroundFor(context, widget.variant)
        : AppPremiumGlassTokens.goldFor(context);
    final size = AppPremiumGlassTokens.iconSizeFor(widget.variant);
    return ExcludeSemantics(
      child: icon == null
          ? AppPremiumSpark(color: color, size: size)
          : Icon(icon, color: color, size: size),
    );
  }

  Widget _label(BuildContext context) {
    final subtitle = widget.subtitle;
    return Column(
      mainAxisSize: .min,
      crossAxisAlignment: widget.variant == .action ? .center : .start,
      children: [
        Text(
          widget.label,
          textAlign: widget.variant == .action ? .center : .start,
          maxLines: widget.variant == .badge ? 1 : null,
          style: AppPremiumGlassTokens.labelFor(context, widget.variant),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: AppSpacing.xs),
          Text(subtitle, style: AppPremiumGlassTokens.subtitleFor(context)),
        ],
      ],
    );
  }
}
