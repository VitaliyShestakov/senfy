import 'dart:math' as math;

import 'package:flutter/physics.dart';
import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/theme/components/glass_navigation_tokens.dart';

/// Keeps its velocity when retargeted, so rapid tab taps remain continuous.
class FloatingNavigationSelection extends StatefulWidget {
  const FloatingNavigationSelection({
    super.key,
    required this.start,
    required this.width,
    required this.availableWidth,
    required this.height,
    this.visible = true,
    this.tracking = false,
  });

  final double start;
  final double width;
  final double availableWidth;
  final double height;
  final bool visible;
  final bool tracking;

  @override
  State<FloatingNavigationSelection> createState() =>
      _FloatingNavigationSelectionState();
}

class _FloatingNavigationSelectionState
    extends State<FloatingNavigationSelection>
    with SingleTickerProviderStateMixin {
  late final AnimationController _position;
  bool _reduceMotion = false;

  @override
  void initState() {
    super.initState();
    _position = AnimationController.unbounded(vsync: this, value: widget.start);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reduceMotion = AppGlassNavigationTokens.reduceMotionFor(context);
    if (_reduceMotion) {
      _position.value = widget.start;
    }
  }

  @override
  void didUpdateWidget(FloatingNavigationSelection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.start != widget.start ||
        oldWidget.tracking != widget.tracking) {
      if (_reduceMotion || widget.tracking) {
        _position.value = widget.start;
      } else {
        _position.animateWith(
          SpringSimulation(
            AppGlassNavigationTokens.selectionSpring,
            _position.value,
            widget.start,
            _position.velocity,
            tolerance: AppGlassNavigationTokens.selectionTolerance,
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _position.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _position,
    builder: (context, child) {
      final stretch = _reduceMotion
          ? 0.0
          : (_position.velocity.abs() / AppGlassNavigationTokens.selectionSpeed)
                .clamp(0.0, AppGlassNavigationTokens.selectionStretch);
      final width = math.min(
        widget.availableWidth,
        widget.width * (1 + stretch),
      );
      final height =
          widget.height *
          (1 - stretch * AppGlassNavigationTokens.selectionSquash);
      final start = (_position.value - (width - widget.width) / 2)
          .clamp(0.0, math.max(0.0, widget.availableWidth - width))
          .toDouble();
      final fill = AppGlassNavigationTokens.selectionFor(context);
      return PositionedDirectional(
        start: start,
        top: (widget.height - height) / 2,
        width: width,
        height: height,
        child: IgnorePointer(
          child: AnimatedOpacity(
            opacity: widget.visible ? 1 : 0,
            duration: _reduceMotion
                ? Duration.zero
                : AppGlassNavigationTokens.dropLiftDuration,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: fill,
                border: Border.all(
                  color: AppGlassNavigationTokens.foregroundFor(context)
                      .withValues(
                        alpha: AppGlassNavigationTokens.selectionRimOpacity,
                      ),
                  width: .5,
                ),
                borderRadius: .circular(height / 2),
              ),
            ),
          ),
        ),
      );
    },
  );
}
