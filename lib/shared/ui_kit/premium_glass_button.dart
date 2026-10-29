import 'package:flutter/material.dart';
import 'package:g1455/g1455.dart';

import '../localization.dart';
import '../theme/app_tokens.dart';
import '../theme/glass_navigation_tokens.dart';
import '../theme/premium_glass_tokens.dart';

export '../theme/premium_glass_tokens.dart' show PremiumGlassVariant;

/// A shared Premium action: real refracting glass with a restrained gold rim.
class AppPremiumGlassButton extends StatefulWidget {
  const AppPremiumGlassButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = .action,
    this.subtitle,
    this.semanticLabel,
    this.icon = Icons.diamond_outlined,
    this.trailingIcon = Icons.chevron_right_rounded,
  });

  final String label;
  final VoidCallback onPressed;
  final PremiumGlassVariant variant;
  final String? subtitle;
  final String? semanticLabel;
  final IconData icon;
  final IconData trailingIcon;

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
    final wide = widget.variant != .badge;
    final radius = AppPremiumGlassTokens.radiusFor(widget.variant);
    final reduceMotion = AppGlassNavigationTokens.reduceMotionFor(context);
    final foreground = AppPremiumGlassTokens.foregroundFor(context);
    final subtitle = widget.subtitle;
    final label = Column(
      mainAxisSize: .min,
      crossAxisAlignment: widget.variant == .action ? .center : .start,
      children: [
        Text(
          widget.label,
          textAlign: widget.variant == .action ? .center : .start,
          maxLines: widget.variant == .badge ? 1 : 2,
          overflow: .ellipsis,
          style: AppPremiumGlassTokens.labelFor(context, widget.variant),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: AppSpacing.xs),
          Text(
            subtitle,
            maxLines: 2,
            overflow: .ellipsis,
            style: context.textTheme.bodySmall?.copyWith(
              height: 1.35,
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ],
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
          child: GlassButton(
            onPressed: widget.onPressed,
            semanticLabel: widget.semanticLabel,
            borderRadius: radius,
            finish: AppPremiumGlassTokens.finishFor(context),
            pressedOverlay: AppPremiumGlassTokens.pressedOverlayFor(context),
            padding: .zero,
            minSize: const Size(0, AppPremiumGlassTokens.minHeight),
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                minHeight: AppPremiumGlassTokens.minHeight,
              ),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: radius,
                  border: Border.all(
                    color: AppPremiumGlassTokens.outlineFor(context),
                    width: .8,
                  ),
                  gradient: AppPremiumGlassTokens.sheenFor(context),
                ),
                child: Padding(
                  padding: AppPremiumGlassTokens.paddingFor(widget.variant),
                  child: Row(
                    mainAxisSize: wide ? .max : .min,
                    children: [
                      DecoratedBox(
                        decoration: AppPremiumGlassTokens.iconDecorationFor(
                          context,
                          widget.variant,
                        ),
                        child: Padding(
                          padding: .all(
                            AppPremiumGlassTokens.iconPaddingFor(
                              widget.variant,
                            ),
                          ),
                          child: Icon(
                            widget.icon,
                            color: AppPremiumGlassTokens.iconForegroundFor(
                              context,
                            ),
                            size: AppPremiumGlassTokens.iconSizeFor(
                              widget.variant,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: AppPremiumGlassTokens.gapFor(widget.variant),
                      ),
                      if (wide) Expanded(child: label) else label,
                      SizedBox(
                        width: AppPremiumGlassTokens.gapFor(widget.variant),
                      ),
                      DecoratedBox(
                        decoration: AppPremiumGlassTokens.arrowDecorationFor(
                          context,
                        ),
                        child: Padding(
                          padding: .all(widget.variant == .badge ? 2 : 6),
                          child: Icon(
                            widget.trailingIcon,
                            color: foreground,
                            size: widget.variant == .badge ? 12 : 18,
                          ),
                        ),
                      ),
                    ],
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
