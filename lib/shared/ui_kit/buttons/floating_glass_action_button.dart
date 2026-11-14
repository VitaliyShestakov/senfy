import 'package:g1455/g1455.dart';
import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/components/floating_glass_tokens.dart';

class AppFloatingGlassActionButton extends StatelessWidget {
  const AppFloatingGlassActionButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon = Icons.add_rounded,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    const radius = BorderRadius.all(
      Radius.circular(AppFloatingGlassTokens.actionSize / 2),
    );
    return Tooltip(
      message: label,
      excludeFromSemantics: true,
      child: SizedBox.square(
        dimension: AppFloatingGlassTokens.actionSize,
        child: DecoratedBox(
          decoration: BoxDecoration(
            shape: .circle,
            boxShadow: AppFloatingGlassTokens.actionShadowsFor(context),
          ),
          child: GlassButton(
            onPressed: onPressed,
            semanticLabel: label,
            borderRadius: radius,
            finish: AppFloatingGlassTokens.finishFor(context),
            pressedOverlay: context.colorScheme.onSurface.withValues(
              alpha: .06,
            ),
            padding: .zero,
            minSize: const .square(AppFloatingGlassTokens.actionSize),
            child: SizedBox.expand(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  shape: .circle,
                  color: AppFloatingGlassTokens.overlayFor(context),
                  border: Border.fromBorderSide(
                    AppFloatingGlassTokens.outlineFor(context),
                  ),
                ),
                child: Icon(
                  icon,
                  size: AppFloatingGlassTokens.actionIconSize,
                  color: context.colorScheme.onSurface.withValues(
                    alpha: onPressed == null ? .4 : 1,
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
