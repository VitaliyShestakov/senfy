import 'package:g1455/g1455.dart';
import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/components/glass_navigation_tokens.dart';

/// Shared capture for navigation and content controls, including modal routes.
class AppGlassHost extends StatelessWidget {
  const AppGlassHost({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => GlassHost(
    backdrop: context.theme.scaffoldBackgroundColor,
    richBackdrop: true,
    minLabelContrast: kTextContrastAA,
    finish: AppGlassNavigationTokens.finishFor(context),
    tier: AppGlassNavigationTokens.tierFor(context),
    child: child,
  );
}
