import 'dart:math' as math;

import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/ui_kit/layout/icon_badge.dart';
import 'package:flutter/material.dart';

class AppBrandMark extends StatelessWidget {
  const AppBrandMark({super.key, this.size = 40, this.decoration});

  final double size;
  final BoxDecoration? decoration;

  @override
  Widget build(BuildContext context) => Semantics(
    image: true,
    label: context.l10n.appName,
    child: AppIconBadge(
      size: size,
      decoration: decoration,
      child: CustomPaint(
        size: Size.square(size),
        painter: _BrandRingPainter(color: context.colorScheme.primary),
      ),
    ),
  );
}

class _BrandRingPainter extends CustomPainter {
  const _BrandRingPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    // Preserve the three arcs and proportions of assets/brand/icon.svg.
    final circle = Rect.fromCircle(
      center: Offset(size.width / 2, size.height / 2),
      radius: size.shortestSide * 240 / 1024,
    );
    final paint = Paint()
      ..color = color
      ..style = .stroke
      ..strokeCap = .round
      ..strokeWidth = size.shortestSide * 80 / 1024;

    canvas.drawArc(circle, -math.pi / 2, 13 * math.pi / 18, false, paint);
    canvas.drawArc(circle, 7 * math.pi / 18, 5 * math.pi / 9, false, paint);
    canvas.drawArc(circle, 10 * math.pi / 9, 2 * math.pi / 9, false, paint);
  }

  @override
  bool shouldRepaint(_BrandRingPainter oldDelegate) =>
      color != oldDelegate.color;
}
