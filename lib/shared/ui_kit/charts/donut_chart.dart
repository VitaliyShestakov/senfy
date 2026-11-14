import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/components/chart_tokens.dart';

@immutable
class AppDonutSection {
  const AppDonutSection({required this.share, required this.color});

  final double share;
  final Color color;
}

/// Draws the ring as strokes, including nearly full circles and tiny shares.
/// Exact amounts and accessible category actions are displayed in the list.
class AppDonutChart extends StatelessWidget {
  const AppDonutChart({
    super.key,
    required this.sections,
    required this.onSelected,
    required this.child,
  });

  final List<AppDonutSection> sections;
  final ValueChanged<int> onSelected;
  final Widget child;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: AppChartTokens.donutSize,
    child: LayoutBuilder(
      builder: (context, constraints) {
        final size = constraints.biggest;
        final painter = _DonutPainter(
          sections: sections,
          emptyColor: context.colorScheme.outlineVariant.withValues(alpha: .45),
        );
        return Stack(
          alignment: .center,
          children: [
            ExcludeSemantics(
              child: GestureDetector(
                behavior: .opaque,
                onTapUp: (details) {
                  final index = painter.sectionAt(details.localPosition, size);
                  if (index != null) {
                    onSelected(index);
                  }
                },
                child: CustomPaint(size: size, painter: painter),
              ),
            ),
            IgnorePointer(child: child),
          ],
        );
      },
    ),
  );
}

class _DonutPainter extends CustomPainter {
  _DonutPainter({required this.sections, required this.emptyColor})
    : shares = List<double>.unmodifiable(
        sections.map((section) => section.share),
      );

  final List<AppDonutSection> sections;
  final List<double> shares;
  final Color emptyColor;

  double get total => shares.fold<double>(0, (sum, share) => sum + share);

  double _radius(Size size) => math.min(
    AppChartTokens.innerRadius + AppChartTokens.ringWidth / 2,
    (size.shortestSide - AppChartTokens.ringWidth) / 2,
  );

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = _radius(size);
    final paint = Paint()
      ..style = .stroke
      ..strokeWidth = AppChartTokens.ringWidth
      ..strokeCap = .butt;
    final sum = total;
    if (sections.isEmpty || sum <= 0) {
      canvas.drawCircle(center, radius, paint..color = emptyColor);
      return;
    }
    final rect = Rect.fromCircle(center: center, radius: radius);
    final angles = List<double>.generate(
      shares.length,
      (index) => shares[index] / sum * math.pi * 2,
      growable: false,
    );
    var start = -math.pi / 2;
    for (var index = 0; index < sections.length; index++) {
      final sweep = angles[index];
      final previous = angles[(index - 1 + angles.length) % angles.length];
      final next = angles[(index + 1) % angles.length];
      // Separators shrink with their neighbours, rather than erasing slivers.
      final gap = AppChartTokens.separatorWidth / radius;
      final before = sections.length == 1
          ? 0.0
          : math.min(gap, math.min(sweep, previous) / 3) / 2;
      final after = sections.length == 1
          ? 0.0
          : math.min(gap, math.min(sweep, next) / 3) / 2;
      var angle = start + before;
      var remaining = sweep - before - after;
      paint.color = sections[index].color;
      // Arcs never reach a full turn: this avoids collapsing near-360° paths.
      while (remaining > 0) {
        final arc = math.min(remaining, math.pi);
        canvas.drawArc(rect, angle, arc, false, paint);
        angle += arc;
        remaining -= arc;
      }
      start += sweep;
    }
  }

  int? sectionAt(Offset position, Size size) {
    final offset = position - size.center(Offset.zero);
    final radius = _radius(size);
    if ((offset.distance - radius).abs() > AppChartTokens.ringWidth / 2 ||
        total <= 0) {
      return null;
    }
    final angle =
        (math.atan2(offset.dy, offset.dx) + math.pi / 2) % (math.pi * 2);
    var end = 0.0;
    for (var index = 0; index < shares.length; index++) {
      end += shares[index] / total * math.pi * 2;
      if (angle < end) {
        return index;
      }
    }
    return shares.isEmpty ? null : shares.length - 1;
  }

  @override
  bool shouldRepaint(_DonutPainter oldDelegate) =>
      oldDelegate.sections != sections || oldDelegate.emptyColor != emptyColor;
}
