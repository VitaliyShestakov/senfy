import 'package:g1455/g1455.dart';
import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/theme/components/glass_navigation_tokens.dart';
import 'package:senfy/shared/theme/components/premium_glass_tokens.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:senfy/shared/ui_kit/feedback/premium_spark.dart';

export 'package:senfy/shared/theme/components/premium_glass_tokens.dart'
    show PremiumGlassVariant;

/// A themed Premium surface with gold accents, static when no action is given.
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
  final VoidCallback? onPressed;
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

  @override
  void didUpdateWidget(AppPremiumGlassButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.onPressed == null) {
      _pressed = false;
    }
  }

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
          child: _PremiumButtonContent(
            variant: widget.variant,
            icon: widget.icon,
            trailingIcon: widget.trailingIcon,
            label: widget.label,
            subtitle: widget.subtitle,
          ),
        ),
      ),
    );
    final subtitle = widget.subtitle;
    final semanticLabel =
        widget.semanticLabel ??
        (subtitle == null ? widget.label : '${widget.label} · $subtitle');
    final onPressed = widget.onPressed;
    final Widget button;
    if (onPressed == null) {
      button = Semantics(
        label: semanticLabel,
        child: ExcludeSemantics(
          child: highContrast
              ? content
              : GlassSurface(
                  borderRadius: radius,
                  finish: AppPremiumGlassTokens.finishFor(context, variant),
                  child: content,
                ),
        ),
      );
    } else {
      button = highContrast
          ? Semantics(
              button: true,
              label: semanticLabel,
              onTap: onPressed,
              child: ExcludeSemantics(
                child: Material(
                  color: AppColors.transparent,
                  borderRadius: radius,
                  clipBehavior: .antiAlias,
                  child: InkWell(
                    onTap: onPressed,
                    excludeFromSemantics: true,
                    child: content,
                  ),
                ),
              ),
            )
          : GlassButton(
              onPressed: onPressed,
              semanticLabel: semanticLabel,
              borderRadius: radius,
              finish: AppPremiumGlassTokens.finishFor(context, variant),
              pressedOverlay: AppPremiumGlassTokens.pressedOverlayFor(context),
              padding: .zero,
              minSize: Size(0, AppPremiumGlassTokens.heightFor(variant)),
              child: content,
            );
    }
    final surface = DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: AppPremiumGlassTokens.shadowsFor(context),
      ),
      child: button,
    );
    if (onPressed == null) {
      return surface;
    }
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
        child: surface,
      ),
    );
  }
}

class _PremiumButtonContent extends StatelessWidget {
  const _PremiumButtonContent({
    required this.variant,
    required this.icon,
    required this.trailingIcon,
    required this.label,
    required this.subtitle,
  });

  final PremiumGlassVariant variant;
  final IconData? icon;

  final IconData? trailingIcon;
  final String label;

  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final trailing = trailingIcon;
    final showLeading = variant != .action || icon != null;
    final labelWidget = _PremiumButtonLabel(
      variant: variant,
      label: label,
      subtitle: subtitle,
    );
    return Row(
      mainAxisSize: variant == .badge ? .min : .max,
      mainAxisAlignment: variant == .action ? .center : .start,
      children: [
        if (showLeading) ...[
          _PremiumButtonLeading(variant: variant, icon: icon),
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
          Expanded(child: labelWidget)
        else
          Flexible(child: labelWidget),
        if (trailing != null) ...[
          SizedBox(width: AppPremiumGlassTokens.gapFor(variant)),
          ExcludeSemantics(
            child: Icon(
              trailing,
              color: variant == .action
                  ? AppPremiumGlassTokens.foregroundFor(context, variant)
                  : AppPremiumGlassTokens.accentFor(context),
              size: AppPremiumGlassTokens.arrowSize,
            ),
          ),
        ],
      ],
    );
  }
}

class _PremiumButtonLeading extends StatelessWidget {
  const _PremiumButtonLeading({required this.variant, required this.icon});

  final PremiumGlassVariant variant;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final color = variant == .action
        ? AppPremiumGlassTokens.foregroundFor(context, variant)
        : AppPremiumGlassTokens.accentFor(context);
    final size = AppPremiumGlassTokens.iconSizeFor(variant);
    return ExcludeSemantics(
      child: icon == null
          ? AppPremiumSpark(color: color, size: size)
          : Icon(icon, color: color, size: size),
    );
  }
}

class _PremiumButtonLabel extends StatelessWidget {
  const _PremiumButtonLabel({
    required this.variant,
    required this.label,
    required this.subtitle,
  });

  final PremiumGlassVariant variant;
  final String label;

  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final subtitle = this.subtitle;

    return Column(
      mainAxisSize: .min,
      crossAxisAlignment: variant == .action ? .center : .start,
      children: [
        Text(
          label,
          textAlign: variant == .action ? .center : .start,
          maxLines: variant == .badge ? 1 : null,
          style: AppPremiumGlassTokens.labelFor(context, variant),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: AppSpacing.xs),
          Text(subtitle, style: AppPremiumGlassTokens.subtitleFor(context)),
        ],
      ],
    );
  }
}
