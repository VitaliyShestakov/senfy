import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/theme/components/premium_glass_tokens.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:g1455/g1455.dart';

/// Shares the same dense surface as Premium buttons, with a decorative curve.
class AppPremiumPanel extends StatelessWidget {
  const AppPremiumPanel({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final radius = AppPremiumGlassTokens.radiusFor(.card);
    final highContrast = MediaQuery.highContrastOf(context);
    final content = DecoratedBox(
      decoration: BoxDecoration(
        color: AppPremiumGlassTokens.backgroundFor(context, .card),
        gradient: highContrast
            ? null
            : AppPremiumGlassTokens.sheenFor(context, .card),
        borderRadius: radius,
        border: Border.all(
          color: AppPremiumGlassTokens.outlineFor(context),
          width: AppPremiumGlassTokens.outlineWidthFor(context),
        ),
      ),
      child: Stack(
        children: [
          if (!highContrast)
            PositionedDirectional(
              top: 0,
              end: 0,
              width: AppPremiumGlassTokens.chartWidth,
              height: AppPremiumGlassTokens.chartHeight,
              child: IgnorePointer(
                child: ExcludeSemantics(
                  child: CustomPaint(
                    painter: _ChartAccentPainter(
                      color: AppPremiumGlassTokens.goldFor(context),
                      opacity: context.isDark ? .2 : .12,
                    ),
                  ),
                ),
              ),
            ),
          Padding(padding: const .all(AppSpacing.xl), child: child),
        ],
      ),
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: AppPremiumGlassTokens.shadowsFor(context),
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: highContrast
            ? content
            : GlassSurface(
                borderRadius: radius,
                finish: AppPremiumGlassTokens.finishFor(context, .card),
                child: content,
              ),
      ),
    );
  }
}

class _ChartAccentPainter extends CustomPainter {
  const _ChartAccentPainter({required this.color, required this.opacity});

  final Color color;
  final double opacity;

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = color.withValues(alpha: opacity / 3)
      ..strokeWidth = AppPremiumGlassTokens.chartStroke;
    for (final fraction in const <double>[.35, .6, .85]) {
      canvas.drawLine(
        Offset(size.width * fraction, 0),
        Offset(size.width * fraction, size.height),
        gridPaint,
      );
    }
    final curve = Path()
      ..moveTo(0, size.height * .8)
      ..cubicTo(
        size.width * .2,
        size.height * .54,
        size.width * .25,
        size.height * .44,
        size.width * .4,
        size.height * .58,
      )
      ..cubicTo(
        size.width * .6,
        size.height * .8,
        size.width * .69,
        size.height * .3,
        size.width,
        size.height * .04,
      );
    canvas.drawPath(
      curve,
      Paint()
        ..color = color.withValues(alpha: opacity)
        ..style = .stroke
        ..strokeWidth = AppPremiumGlassTokens.chartStroke,
    );
    final metric = curve.computeMetrics().first;
    final point = metric.getTangentForOffset(metric.length * .8)?.position;
    if (point != null) {
      canvas.drawCircle(
        point,
        AppPremiumGlassTokens.chartPointRadius,
        Paint()..color = color.withValues(alpha: opacity * 2),
      );
    }
  }

  @override
  bool shouldRepaint(_ChartAccentPainter oldDelegate) =>
      color != oldDelegate.color || opacity != oldDelegate.opacity;
}
