import 'package:g1455/g1455.dart';
import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/components/premium_glass_tokens.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';

/// A themed Premium surface with a shared decorative growth chart.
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
        border: AppPremiumGlassTokens.panelBorderFor(context),
      ),
      child: Stack(
        children: [
          if (!highContrast)
            Positioned.fill(
              child: IgnorePointer(
                child: ExcludeSemantics(
                  child: CustomPaint(
                    painter: _ChartAccentPainter(
                      color: AppPremiumGlassTokens.accentFor(context),
                      isDark: context.isDark,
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
  const _ChartAccentPainter({required this.color, required this.isDark});

  final Color color;
  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    final bounds = Offset.zero & size;
    final sweep = Path()
      ..moveTo(0, size.height * .58)
      ..cubicTo(
        size.width * .45,
        size.height * .38,
        size.width * .72,
        size.height * .56,
        size.width,
        size.height * .28,
      )
      ..lineTo(size.width, size.height * .74)
      ..cubicTo(
        size.width * .65,
        size.height * .96,
        size.width * .24,
        size.height * .78,
        0,
        size.height,
      )
      ..close();
    canvas.drawPath(
      sweep,
      Paint()
        ..shader = LinearGradient(
          begin: .topRight,
          end: .bottomLeft,
          colors: <Color>[
            color.withValues(alpha: isDark ? .06 : .045),
            color.withValues(alpha: 0),
          ],
        ).createShader(bounds),
    );

    // Both themes use exactly the same chart geometry; only colors differ.
    final width = size.width * AppPremiumGlassTokens.chartWidthFraction;
    final height = width / AppPremiumGlassTokens.chartAspectRatio;
    canvas.save();
    canvas.translate(size.width - width, 0);

    final gridPaint = Paint()
      ..color = color.withValues(alpha: isDark ? .12 : .08)
      ..strokeWidth = .6;
    for (final fraction in const <double>[.38, .64, .88]) {
      canvas.drawLine(
        Offset(width * fraction, 0),
        Offset(width * fraction, height * .72),
        gridPaint,
      );
    }

    const tops = <double>[.86, .78, .70, .61, .47, .35];
    for (var index = 0; index < tops.length; index++) {
      final bar = Rect.fromLTRB(
        width * (.21 + index * .133),
        height * tops[index],
        width * (.295 + index * .133),
        height,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(bar, const Radius.circular(3)),
        Paint()
          ..shader = LinearGradient(
            begin: .topCenter,
            end: .bottomCenter,
            colors: <Color>[
              color.withValues(alpha: isDark ? .85 : .36),
              color.withValues(alpha: 0),
            ],
          ).createShader(bar),
      );
    }

    final curve = Path()
      ..moveTo(0, height * .76)
      ..cubicTo(
        width * .22,
        height * .61,
        width * .43,
        height * .65,
        width * .59,
        height * .44,
      )
      ..cubicTo(
        width * .76,
        height * .23,
        width * .88,
        height * .12,
        width,
        height * .10,
      );
    canvas.drawPath(
      curve,
      Paint()
        ..color = color.withValues(alpha: isDark ? .8 : .48)
        ..style = .stroke
        ..strokeWidth = AppPremiumGlassTokens.chartStroke,
    );
    final metric = curve.computeMetrics().first;
    final point = metric.getTangentForOffset(metric.length * .8)?.position;
    if (point != null) {
      final glowRadius = AppPremiumGlassTokens.chartPointRadius * 4;
      canvas.drawCircle(
        point,
        glowRadius,
        Paint()
          ..shader = RadialGradient(
            colors: <Color>[
              color.withValues(alpha: isDark ? .35 : .12),
              color.withValues(alpha: 0),
            ],
          ).createShader(Rect.fromCircle(center: point, radius: glowRadius)),
      );
      canvas.drawCircle(
        point,
        AppPremiumGlassTokens.chartPointRadius,
        Paint()..color = color.withValues(alpha: isDark ? 1 : .8),
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_ChartAccentPainter oldDelegate) =>
      color != oldDelegate.color || isDark != oldDelegate.isDark;
}
