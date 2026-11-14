import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:senfy/features/companion/presentation/shared/companion_spine_assets.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:senfy/shared/ui_kit/buttons/app_secondary_button.dart';
import 'package:senfy/shared/ui_kit/feedback/app_error_state.dart';
import 'package:senfy/shared/ui_kit/layout/app_card.dart';
import 'package:spine_flutter/spine_flutter.dart' as spine;

// External animation names stay at this prototype's rendering boundary.
enum _OwlPose {
  idle('idle'),
  left('left'),
  right('right'),
  up('up'),
  down('down');

  const _OwlPose(this.animation);

  final String animation;
}

class SpinePrototypeScreen extends StatefulWidget {
  const SpinePrototypeScreen({super.key});

  @override
  State<SpinePrototypeScreen> createState() => _SpinePrototypeScreenState();
}

class _SpinePrototypeScreenState extends State<SpinePrototypeScreen>
    with WidgetsBindingObserver {
  late spine.SpineWidgetController _controller;
  spine.SkeletonDrawableFlutter? _drawable;
  Timer? _reaction;
  _OwlPose _pose = .idle;
  bool _failed = false;
  bool _ready = false;
  bool _paused = false;
  bool _resumed = true;
  bool _motionEnabled = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    unawaited(_load());
  }

  Future<void> _load() async {
    setState(() => _failed = false);
    try {
      final drawable = await CompanionSpineAssets.load(
        atlas: 'assets/spine_prototype/owl.atlas',
        skeleton: 'assets/spine_prototype/owl-pro.json',
      );
      if (!mounted) {
        drawable.dispose();
        return;
      }
      _controller = spine.SpineWidgetController(onInitialized: _initialize);
      setState(() => _drawable = drawable);
    } catch (_) {
      if (mounted) {
        setState(() => _failed = true);
      }
    }
  }

  void _initialize(spine.SpineWidgetController controller) {
    controller.animationStateData.defaultMix = .2;
    controller.animationState.setAnimation(0, _OwlPose.idle.animation, true);
    controller.animationState.setAnimation(2, 'blink', true);
    _ready = true;
    _syncPlayback();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _motionEnabled =
        !MediaQuery.disableAnimationsOf(context) &&
        TickerMode.valuesOf(context).enabled;
    _syncPlayback();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _resumed = state == .resumed;
    _syncPlayback();
  }

  void _syncPlayback() {
    if (!_ready) {
      return;
    }
    if (_motionEnabled && _resumed && !_paused) {
      if (!_controller.isPlaying) {
        _controller.resume();
      }
    } else {
      _controller.pause();
    }
  }

  void _look(Offset position, Size size) {
    if (!_ready || !_controller.isPlaying) {
      return;
    }
    _reaction?.cancel();
    final x = position.dx / size.width - .5;
    final y = position.dy / size.height - .5;
    final _OwlPose pose;
    if (x.abs() < .08 && y.abs() < .08) {
      pose = .idle;
    } else if (x.abs() > y.abs()) {
      pose = x < 0 ? .left : .right;
    } else {
      pose = y < 0 ? .up : .down;
    }
    if (_pose == pose) {
      return;
    }
    _pose = pose;
    if (pose == .idle) {
      _controller.animationState.setEmptyAnimation(1, .25);
    } else {
      _controller.animationState.setAnimation(1, pose.animation, true);
    }
  }

  void _rest() {
    if (!_ready) {
      return;
    }
    _pose = .idle;
    _controller.animationState.setEmptyAnimation(1, .3);
  }

  void _pet() {
    if (!_ready || !_controller.isPlaying) {
      return;
    }
    _reaction?.cancel();
    _pose = .down;
    _controller.animationState.setAnimation(1, _pose.animation, true);
    _controller.animationState.setAnimation(2, 'blink', true).trackTime = .4;
    _reaction = Timer(const Duration(milliseconds: 650), _rest);
  }

  void _togglePlayback() {
    setState(() => _paused = !_paused);
    _syncPlayback();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _reaction?.cancel();
    if (!_ready) {
      _drawable?.dispose();
    }
    // SpineWidget.fromDrawable owns and disposes an attached drawable.
    // Late loads dispose their own resources in _load when no longer mounted.
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final drawable = _drawable;
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.companionSpinePrototype)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: AppSizes.contentWidth),
            child: ListView(
              padding: AppSpacing.page,
              children: [
                Text(context.l10n.companionSpineHint),
                const SizedBox(height: AppSpacing.xl),
                AppCard(
                  padding: .zero,
                  child: ClipRRect(
                    borderRadius: .circular(AppRadii.card),
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: _failed
                          ? AppErrorState(
                              title: context.l10n.errorGeneric,
                              message: context.l10n.companionSpinePrototype,
                              onRetry: _load,
                            )
                          : drawable == null
                          ? const Center(child: CircularProgressIndicator())
                          : LayoutBuilder(
                              builder: (context, constraints) => Semantics(
                                button: true,
                                label: context.l10n.companionPet,
                                onTap: _pet,
                                child: GestureDetector(
                                  behavior: .opaque,
                                  excludeFromSemantics: true,
                                  onTap: _pet,
                                  onPanStart: (details) => _look(
                                    details.localPosition,
                                    constraints.biggest,
                                  ),
                                  onPanUpdate: (details) => _look(
                                    details.localPosition,
                                    constraints.biggest,
                                  ),
                                  onPanEnd: (_) => _rest(),
                                  onPanCancel: _rest,
                                  child: RepaintBoundary(
                                    child: spine.SpineWidget.fromDrawable(
                                      drawable,
                                      _controller,
                                      boundsProvider: spine.RawBounds(
                                        -750,
                                        -350,
                                        1550,
                                        1100,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                AppSecondaryButton.icon(
                  onPressed: _ready && _motionEnabled ? _togglePlayback : null,
                  icon: Icon(
                    _paused ? Icons.play_arrow_rounded : Icons.pause_rounded,
                  ),
                  label: Text(
                    _paused
                        ? context.l10n.companionAnimationResume
                        : context.l10n.companionAnimationPause,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
