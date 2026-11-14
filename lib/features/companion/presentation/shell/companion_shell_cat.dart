import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:senfy/core/diagnostics/app_logger.dart';
import 'package:senfy/features/companion/domain/companion.dart';
import 'package:senfy/features/companion/presentation/shared/companion_spine_assets.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/components/glass_navigation_tokens.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:spine_flutter/spine_flutter.dart' as spine;

abstract final class _CatTokens {
  static const size = Size(132, 132);
  static const foot = Offset(66, 66);
  static const duration = Duration(seconds: 48);
  static const perchHeight = 76.0;
}

enum _CatAnimation {
  walk('walk'),
  climb('climb'),
  idle('idle'),
  lieDown('lie_down'),
  sleep('sleep'),
  wake('wake'),
  pet('pet');

  const _CatAnimation(this.code);

  final String code;
}

/// Keeps the route and skeleton local to the renderer, without per-frame Bloc
/// events or pointer interception outside the cat's own bounds.
class CompanionShellCat extends StatefulWidget {
  const CompanionShellCat({
    super.key,
    required this.child,
    required this.navigationKey,
    required this.perchKey,
    required this.onPet,
    required this.logger,
  });

  final Widget child;
  final GlobalKey navigationKey;
  final GlobalKey perchKey;
  final VoidCallback onPet;
  final AppLogger logger;

  @override
  State<CompanionShellCat> createState() => _CompanionShellCatState();
}

class _CompanionShellCatState extends State<CompanionShellCat>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  final GlobalKey _surfaceKey = GlobalKey();
  late final AnimationController _route;
  late spine.SpineWidgetController _controller;
  spine.SkeletonDrawableFlutter? _drawable;
  spine.Bone? _root;
  bool _blinking = false;
  _CatGeometry? _geometry;
  _CatAnimation? _animation;
  Timer? _reaction;
  Size? _lastSize;
  bool _measurePending = false;
  bool _loading = false;
  bool _failed = false;
  bool _ready = false;
  bool _allowed = false;
  bool _reduceMotion = true;
  bool _keyboardOpen = false;
  bool _resumed = true;
  bool _interacting = false;

  bool get _roaming =>
      !_reduceMotion && !_keyboardOpen && (_geometry?.canRoam ?? false);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _route = AnimationController(vsync: this, duration: _CatTokens.duration)
      ..addListener(_advance);
    unawaited(_load());
  }

  Future<void> _load() async {
    if (_loading) {
      return;
    }
    _loading = true;
    try {
      final drawable = await CompanionSpineAssets.load(
        atlas: 'assets/companion/cat_shell.atlas',
        skeleton: 'assets/companion/cat_shell.json',
      );
      if (!mounted) {
        drawable.dispose();
        return;
      }
      _controller = spine.SpineWidgetController(
        onInitialized: _initialize,
        onBeforeUpdateWorldTransforms: _orient,
      );
      setState(() {
        _drawable = drawable;
        _failed = false;
      });
    } catch (error, stack) {
      widget.logger.log(
        .warning,
        'Could not load shell cat',
        error: error,
        stackTrace: stack,
      );
      if (mounted) {
        setState(() => _failed = true);
      }
    } finally {
      _loading = false;
    }
  }

  void _initialize(spine.SpineWidgetController controller) {
    _ready = true;
    _root = controller.skeleton.findBone('root');
    controller.animationStateData.defaultMix = .18;
    controller.animationStateData.setMix(
      _CatAnimation.lieDown.code,
      _CatAnimation.sleep.code,
      0,
    );
    controller.animationStateData.setMix(
      _CatAnimation.sleep.code,
      _CatAnimation.wake.code,
      0,
    );
    _syncMotion();
    controller.drawable.update(0);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reduceMotion = MediaQuery.disableAnimationsOf(context);
    _keyboardOpen = context.viewInsets.bottom > 0;
    _allowed =
        !_reduceMotion &&
        !_keyboardOpen &&
        TickerMode.valuesOf(context).enabled &&
        (ModalRoute.isCurrentOf(context) ?? true);
    _scheduleMeasure();
    _syncMotion();
  }

  @override
  void didUpdateWidget(covariant CompanionShellCat oldWidget) {
    super.didUpdateWidget(oldWidget);
    _scheduleMeasure();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _resumed = state == .resumed;
    _syncMotion();
  }

  void _scheduleMeasure() {
    if (_measurePending) {
      return;
    }
    _measurePending = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _measurePending = false;
      if (!mounted) {
        return;
      }
      final surface = _surfaceKey.currentContext?.findRenderObject();
      final nav = widget.navigationKey.currentContext?.findRenderObject();
      final perch = widget.perchKey.currentContext?.findRenderObject();
      if (surface is! RenderBox ||
          nav is! RenderBox ||
          perch is! RenderBox ||
          !surface.hasSize ||
          !nav.hasSize ||
          !perch.hasSize) {
        return;
      }
      final navigation = nav.localToGlobal(.zero, ancestor: surface) & nav.size;
      final bed = perch.localToGlobal(.zero, ancestor: surface) & perch.size;
      final geometry = _CatGeometry(navigation: navigation, bed: bed);
      if (_geometry?.navigation != navigation || _geometry?.bed != bed) {
        setState(() => _geometry = geometry);
      }
      _syncMotion();
    });
  }

  void _syncMotion() {
    if (!_ready) {
      return;
    }
    final animate = _allowed && _resumed;
    if (animate) {
      if (!_controller.isPlaying) {
        _controller.resume();
      }
      if (_roaming && !_interacting && !_route.isAnimating) {
        _route.repeat();
      }
    } else {
      _controller.pause();
    }
    if (!animate || !_roaming || _interacting) {
      _route.stop();
    }
    _advance();
    if (!animate) {
      _orient(_controller);
      _controller.drawable.update(0);
    }
  }

  _CatPose _pose(_CatGeometry geometry) => !_roaming
      ? _CatPose(geometry.rest, animation: .sleep)
      : _CatPose.at(_route.value * 48, geometry);

  void _advance() {
    if (!_ready || _geometry == null) {
      return;
    }
    final animation = _interacting && _roaming
        ? _CatAnimation.pet
        : _pose(_geometry!).animation;
    _orient(_controller);
    if (_animation == animation) {
      return;
    }
    _animation = animation;
    final loop = switch (animation) {
      .walk || .climb || .idle || .sleep => true,
      .lieDown || .wake || .pet => false,
    };
    _controller.animationState.setAnimation(0, animation.code, loop);
    final blinking =
        animation == .walk || animation == .climb || animation == .idle;
    if (blinking != _blinking) {
      _blinking = blinking;
      if (blinking) {
        _controller.animationState.setAnimation(2, 'blink', true);
      } else {
        _controller.animationState.clearTrack(2);
      }
    }
  }

  void _orient(spine.SpineWidgetController controller) {
    final geometry = _geometry;
    final root = _root;
    if (geometry == null || root == null) {
      return;
    }
    final pose = _pose(geometry);
    root.pose.rotation = -pose.angle * 180 / math.pi;
    root.pose.scaleX = pose.flip ? -1 : 1;
  }

  void _pet() {
    if (!_ready) {
      return;
    }
    _reaction?.cancel();
    _interacting = true;
    _animation = null;
    _syncMotion();
    unawaited(HapticFeedback.selectionClick());
    widget.onPet();
    _reaction = Timer(const Duration(milliseconds: 1200), () {
      if (!mounted) {
        return;
      }
      _interacting = false;
      _syncMotion();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _reaction?.cancel();
    _route.dispose();
    _root = null;
    // An attached SpineWidget owns its drawable; unmounted loads release theirs.
    if (!_ready) {
      _drawable?.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      if (_lastSize != constraints.biggest) {
        _lastSize = constraints.biggest;
        _scheduleMeasure();
      }
      final geometry = _geometry;
      final drawable = _drawable;
      return Stack(
        key: _surfaceKey,
        fit: .expand,
        children: [
          widget.child,
          if (geometry != null && drawable != null)
            Positioned.fill(
              child: AnimatedBuilder(
                animation: _route,
                child: IgnorePointer(
                  child: RepaintBoundary(
                    child: spine.SpineWidget.fromDrawable(
                      drawable,
                      _controller,
                      boundsProvider: spine.RawBounds(-135, -135, 270, 270),
                    ),
                  ),
                ),
                builder: (context, cat) {
                  final pose = _pose(geometry);
                  return Stack(
                    clipBehavior: .none,
                    children: [
                      Positioned(
                        left: pose.foot.dx - _CatTokens.foot.dx,
                        top: pose.foot.dy - _CatTokens.foot.dy,
                        width: _CatTokens.size.width,
                        height: _CatTokens.size.height,
                        child: cat!,
                      ),
                      Positioned.fromRect(
                        rect: pose.hitBounds,
                        child: Semantics(
                          button: true,
                          label: context.l10n.companionPet,
                          onTap: _pet,
                          child: GestureDetector(
                            behavior: .opaque,
                            excludeFromSemantics: true,
                            onTap: _pet,
                            child: const SizedBox.expand(),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          if (_failed && geometry != null)
            Positioned(
              left: geometry.rest.dx - 22,
              top: geometry.rest.dy - 44,
              child: IconButton(
                tooltip: context.l10n.retry,
                onPressed: _load,
                icon: const Icon(Icons.refresh_rounded),
              ),
            ),
        ],
      );
    },
  );
}

class CompanionCatPerch extends StatelessWidget {
  const CompanionCatPerch({super.key, required this.anchorKey});

  final GlobalKey anchorKey;

  static const height = _CatTokens.perchHeight;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: height,
    child: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: AppSizes.contentWidth),
        child: Padding(
          padding: const .symmetric(horizontal: AppSpacing.xl),
          child: Align(
            alignment: .bottomRight,
            child: SizedBox(
              key: anchorKey,
              width: 100,
              height: 32,
              child: Image.asset(
                'assets/companion/simpleBed.png',
                fit: .fill,
                cacheWidth: 256,
                semanticLabel: context.l10n.companionItem(
                  RoomItem.simpleBed.code,
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

class _CatGeometry {
  const _CatGeometry({required this.navigation, required this.bed});

  final Rect navigation;
  final Rect bed;

  double get floor => navigation.top + AppGlassNavigationTokens.verticalMargin;

  double get inset => math.max(
    AppGlassNavigationTokens.horizontalMargin,
    (navigation.width - AppSizes.contentWidth) / 2,
  );

  double get wall => navigation.left + inset + 4;

  Offset get left => Offset(wall + _CatTokens.foot.dx, floor);

  Offset get right =>
      Offset(navigation.right - inset - _CatTokens.foot.dx, floor);

  Offset get rest => Offset(bed.center.dx, bed.top + 14);

  Offset get upperLeft => Offset(left.dx, rest.dy);

  bool get canRoam => floor - rest.dy > 132 && right.dx > left.dx;
}

class _CatPose {
  const _CatPose(
    this.foot, {
    required this.animation,
    this.angle = 0,
    this.flip = false,
  });

  final Offset foot;
  final _CatAnimation animation;
  final double angle;
  final bool flip;

  Rect get hitBounds {
    final sleeping = animation == .sleep || animation == .lieDown;
    final local = sleeping
        ? const Rect.fromLTRB(-38, -44, 42, 4)
        : const Rect.fromLTRB(-43, -62, 44, 4);
    var left = double.infinity;
    var top = double.infinity;
    var right = double.negativeInfinity;
    var bottom = double.negativeInfinity;
    for (final corner in <Offset>[
      local.topLeft,
      local.topRight,
      local.bottomLeft,
      local.bottomRight,
    ]) {
      final x = flip ? -corner.dx : corner.dx;
      final point =
          foot +
          Offset(
            x * math.cos(angle) - corner.dy * math.sin(angle),
            x * math.sin(angle) + corner.dy * math.cos(angle),
          );
      left = math.min(left, point.dx);
      top = math.min(top, point.dy);
      right = math.max(right, point.dx);
      bottom = math.max(bottom, point.dy);
    }
    return Rect.fromLTRB(left, top, right, bottom);
  }

  factory _CatPose.at(double seconds, _CatGeometry geometry) {
    final left = geometry.left;
    final right = geometry.right;
    final upper = geometry.upperLeft;
    final rest = geometry.rest;
    final bottomWall = Offset(geometry.wall, left.dy);
    final topWall = Offset(geometry.wall, rest.dy);
    if (seconds < 4) {
      return _CatPose(Offset.lerp(left, right, seconds / 4)!, animation: .walk);
    }
    if (seconds < 4.6) {
      return _CatPose(right, animation: .idle);
    }
    if (seconds < 8) {
      return _CatPose(
        Offset.lerp(right, left, (seconds - 4.6) / 3.4)!,
        animation: .walk,
        flip: true,
      );
    }
    if (seconds < 9) {
      final t = Curves.easeInOut.transform(seconds - 8);
      return _CatPose(
        Offset.lerp(left, bottomWall, t)!,
        animation: .climb,
        angle: t * math.pi / 2,
        flip: true,
      );
    }
    if (seconds < 15) {
      return _CatPose(
        Offset.lerp(bottomWall, topWall, (seconds - 9) / 6)!,
        animation: .climb,
        angle: math.pi / 2,
        flip: true,
      );
    }
    if (seconds < 16) {
      final t = Curves.easeInOut.transform(seconds - 15);
      return _CatPose(
        Offset.lerp(topWall, upper, t)!,
        animation: .climb,
        angle: (1 - t) * math.pi / 2,
        flip: t < .5,
      );
    }
    if (seconds < 19) {
      return _CatPose(
        Offset.lerp(upper, rest, (seconds - 16) / 3)!,
        animation: .walk,
      );
    }
    if (seconds < 20) {
      return _CatPose(rest, animation: .lieDown);
    }
    if (seconds < 33) {
      return _CatPose(rest, animation: .sleep);
    }
    if (seconds < 34) {
      return _CatPose(rest, animation: .wake);
    }
    if (seconds < 37) {
      return _CatPose(
        Offset.lerp(rest, upper, (seconds - 34) / 3)!,
        animation: .walk,
        flip: true,
      );
    }
    if (seconds < 38) {
      final t = Curves.easeInOut.transform(seconds - 37);
      return _CatPose(
        Offset.lerp(upper, topWall, t)!,
        animation: .climb,
        angle: t * math.pi / 2,
        flip: t < .5,
      );
    }
    if (seconds < 44) {
      return _CatPose(
        Offset.lerp(topWall, bottomWall, (seconds - 38) / 6)!,
        animation: .climb,
        angle: math.pi / 2,
      );
    }
    if (seconds < 45) {
      final t = Curves.easeInOut.transform(seconds - 44);
      return _CatPose(
        Offset.lerp(bottomWall, left, t)!,
        animation: .climb,
        angle: (1 - t) * math.pi / 2,
      );
    }
    return _CatPose(left, animation: .idle);
  }
}
