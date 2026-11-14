import 'dart:math' as math;

import 'package:flutter/physics.dart';
import 'package:g1455/g1455.dart';
import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/theme/components/glass_navigation_tokens.dart';

/// A lifted lens over the bar's existing labels, without a second label copy.
class NavigationGlassDrop extends StatefulWidget {
  const NavigationGlassDrop({
    super.key,
    required this.start,
    required this.width,
    required this.height,
    required this.stageWidth,
    required this.stageHeight,
    required this.pressed,
    this.tracking = false,
  });

  final double start;
  final double width;
  final double height;
  final double stageWidth;
  final double stageHeight;
  final bool pressed;
  final bool tracking;

  @override
  State<NavigationGlassDrop> createState() => _NavigationGlassDropState();
}

class _NavigationGlassDropState extends State<NavigationGlassDrop>
    with TickerProviderStateMixin {
  late final AnimationController _position;
  late final AnimationController _lift;
  late final Listenable _motion;
  bool _reduceMotion = false;

  @override
  void initState() {
    super.initState();
    _position = AnimationController.unbounded(vsync: this, value: widget.start);
    _lift = AnimationController(
      vsync: this,
      duration: AppGlassNavigationTokens.dropLiftDuration,
      reverseDuration: AppGlassNavigationTokens.dropReleaseDuration,
    )..addStatusListener(_onLiftStatus);
    _motion = Listenable.merge(<Listenable>[_position, _lift]);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reduceMotion = AppGlassNavigationTokens.reduceMotionFor(context);
    if (_reduceMotion) {
      _position.value = widget.start;
      _lift.value = 0;
    }
  }

  @override
  void didUpdateWidget(NavigationGlassDrop oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_reduceMotion) {
      _position.value = widget.start;
      _lift.value = 0;
      return;
    }
    if (widget.start != oldWidget.start ||
        widget.tracking != oldWidget.tracking) {
      if (widget.tracking) {
        // Follow the finger directly; a settling spring would lag behind it.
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
    if (widget.pressed != oldWidget.pressed) {
      if (widget.pressed) {
        _lift.forward();
      } else if (_lift.status != .forward) {
        _lift.reverse();
      }
      // Even a quick tap completes the lift before settling back down.
    }
  }

  void _onLiftStatus(AnimationStatus status) {
    if (status == .completed && !widget.pressed && !_reduceMotion) {
      _lift.reverse();
    }
  }

  @override
  void dispose() {
    _position.dispose();
    _lift.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: GlassTravel(
      child: RepaintBoundary(
        child: AnimatedBuilder(
          animation: _motion,
          builder: (context, child) {
            final lift = Curves.easeOutCubic.transform(_lift.value);
            final stretch =
                (_position.velocity.abs() /
                        AppGlassNavigationTokens.selectionSpeed)
                    .clamp(0.0, AppGlassNavigationTokens.dropStretch) *
                lift;
            final width = math.min(
              widget.stageWidth,
              (widget.width + AppGlassNavigationTokens.dropGrow * 2 * lift) *
                  (1 + stretch),
            );
            final height = math.min(
              widget.stageHeight,
              (widget.height + AppGlassNavigationTokens.dropGrow * 2 * lift) *
                  (1 - stretch * AppGlassNavigationTokens.selectionSquash),
            );
            final start =
                (AppGlassNavigationTokens.dropMargin +
                        _position.value -
                        (width - widget.width) / 2)
                    .clamp(0.0, math.max(0.0, widget.stageWidth - width))
                    .toDouble();
            return Stack(
              clipBehavior: .none,
              children: [
                PositionedDirectional(
                  start: start,
                  top: (widget.stageHeight - height) / 2,
                  width: width,
                  height: height,
                  child: GlassSurface(
                    borderRadius: .circular(height / 2),
                    finish: GlassFinish.clear.copyWith(
                      optics: kGlassDropOptics.copyWith(
                        zoom: AppGlassNavigationTokens.dropZoom,
                      ),
                    ),
                    materialize: lift,
                    labelled: false,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    ),
  );
}
