import 'package:material_ui/material_ui.dart';

/// A small four-point brand accent, drawn without an image asset.
class AppPremiumSpark extends StatelessWidget {
  const AppPremiumSpark({super.key, required this.color, required this.size});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: SizedBox.square(
      dimension: size,
      child: CustomPaint(painter: _SparkPainter(color)),
    ),
  );
}

class _SparkPainter extends CustomPainter {
  const _SparkPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(size.width * .5, 0)
      ..cubicTo(
        size.width * .63,
        size.height * .37,
        size.width * .63,
        size.height * .37,
        size.width,
        size.height * .5,
      )
      ..cubicTo(
        size.width * .63,
        size.height * .63,
        size.width * .63,
        size.height * .63,
        size.width * .5,
        size.height,
      )
      ..cubicTo(
        size.width * .37,
        size.height * .63,
        size.width * .37,
        size.height * .63,
        0,
        size.height * .5,
      )
      ..cubicTo(
        size.width * .37,
        size.height * .37,
        size.width * .37,
        size.height * .37,
        size.width * .5,
        0,
      )
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_SparkPainter oldDelegate) => color != oldDelegate.color;
}
