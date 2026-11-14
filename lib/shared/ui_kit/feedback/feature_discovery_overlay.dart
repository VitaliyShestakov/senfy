import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:senfy/core/diagnostics/app_logger.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/components/feature_discovery_tokens.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:senfy/shared/ui_kit/buttons/app_primary_button.dart';
import 'package:senfy/shared/ui_kit/buttons/app_secondary_button.dart';
import 'package:senfy/shared/ui_kit/buttons/app_text_button.dart';

class AppFeatureDiscoveryStep<T extends State<StatefulWidget>> {
  const AppFeatureDiscoveryStep({
    required this.targetKey,
    required this.title,
    required this.message,
  });

  final GlobalKey<T> targetKey;
  final String title;
  final String message;
}

/// An informational layer over the child, without pushing a navigator route.
class AppFeatureDiscovery<T extends State<StatefulWidget>>
    extends StatefulWidget {
  const AppFeatureDiscovery({
    super.key,
    required this.child,
    required this.steps,
    required this.enabled,
    required this.onPresented,
    required this.onDismissed,
    required this.onInterrupted,
    this.logger = const NoopAppLogger(),
  });

  final Widget child;
  final List<AppFeatureDiscoveryStep<T>> steps;
  final bool enabled;
  final VoidCallback onPresented;
  final VoidCallback onDismissed;
  final VoidCallback onInterrupted;
  final AppLogger logger;

  @override
  State<AppFeatureDiscovery<T>> createState() => _AppFeatureDiscoveryState<T>();
}

class _AppFeatureDiscoveryState<T extends State<StatefulWidget>>
    extends State<AppFeatureDiscovery<T>>
    with WidgetsBindingObserver {
  final GlobalKey<State<StatefulWidget>> _stageKey = .new();
  ModalRoute<Object?>? _route;
  Animation<double>? _routeAnimation;
  Rect? _target;
  double? _anchorTop;
  bool _scheduled = false;
  bool _finished = false;
  bool _presented = false;
  int _stepIndex = 0;

  @override
  void initState() {
    super.initState();
    _validateSteps();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of<Object?>(context);
    if (route != _route) {
      _routeAnimation?.removeStatusListener(_onRouteAnimation);
      _route = route;
      _routeAnimation = route?.animation;
      _routeAnimation?.addStatusListener(_onRouteAnimation);
    }
    _scheduleMeasurement();
  }

  @override
  void didUpdateWidget(AppFeatureDiscovery<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    _validateSteps();
    _stepIndex = _stepIndex.clamp(0, widget.steps.length - 1);
    if (widget.enabled && !oldWidget.enabled && _finished) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && widget.enabled && _finished) {
          widget.onInterrupted();
        }
      });
    }
    if (!widget.enabled) {
      _target = null;
    }
    _scheduleMeasurement();
  }

  @override
  void dispose() {
    _routeAnimation?.removeStatusListener(_onRouteAnimation);
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeMetrics() => _scheduleMeasurement();

  void _validateSteps() {
    if (widget.steps.isEmpty) {
      throw ArgumentError('Feature discovery requires at least one step');
    }
  }

  @override
  void didChangeTextScaleFactor() => _scheduleMeasurement();

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == .resumed) {
      _scheduleMeasurement();
    } else if (_target != null) {
      _interrupt();
    }
  }

  void _onRouteAnimation(AnimationStatus status) => _scheduleMeasurement();

  void _scheduleMeasurement() {
    if (_scheduled || !widget.enabled || _finished) {
      return;
    }
    _scheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scheduled = false;
      if (mounted && widget.enabled && !_finished) {
        try {
          _measureTarget();
        } catch (error, stackTrace) {
          widget.logger.log(
            .warning,
            'Feature discovery presentation failed',
            error: error,
            stackTrace: stackTrace,
          );
          _interrupt();
        }
      }
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  void _measureTarget() {
    final lifecycle = WidgetsBinding.instance.lifecycleState;
    final animation = _routeAnimation;
    if (_route?.isCurrent != true ||
        (animation != null && animation.status != .completed) ||
        (lifecycle != null && lifecycle != .resumed)) {
      // Readiness changes will schedule another measurement, not consume a hint.
      return;
    }
    if (context.viewInsets.bottom > 0) {
      return;
    }
    final rect = _readTarget(widget.steps[_stepIndex]);
    if (rect == null) {
      return;
    }
    final anchorTop = _readAnchorTop(rect);
    if (_target == rect && _anchorTop == anchorTop) {
      return;
    }
    setState(() {
      _target = rect;
      _anchorTop = anchorTop;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _target != null && !_finished && !_presented) {
        _presented = true;
        widget.logger.log(.info, 'Feature discovery displayed');
        widget.onPresented();
      }
    });
  }

  Rect? _readTarget(AppFeatureDiscoveryStep<T> step) {
    final target = step.targetKey.currentContext?.findRenderObject();
    final stage = _stageKey.currentContext?.findRenderObject();
    if (target is! RenderBox ||
        stage is! RenderBox ||
        !target.attached ||
        !stage.attached ||
        !target.hasSize ||
        !stage.hasSize ||
        target.size.isEmpty ||
        stage.size.isEmpty) {
      widget.logger.log(.debug, 'Feature discovery is waiting for layout');
      return null;
    }
    final origin = target.localToGlobal(Offset.zero, ancestor: stage);
    final rect = origin & target.size;
    final bounds = Offset.zero & stage.size;
    if (!rect.isFinite ||
        !bounds.contains(rect.center) ||
        rect.top <=
            MediaQuery.paddingOf(context).top +
                AppSpacing.lg +
                AppFeatureDiscoveryTokens.labelGap +
                AppSizes.listItemHeight) {
      widget.logger.log(
        .debug,
        'Feature discovery target is outside the viewport',
      );
      return null;
    }
    return rect;
  }

  double _readAnchorTop(Rect current) {
    var top = current.top;
    for (final step in widget.steps) {
      final rect = _readTarget(step);
      if (rect != null) {
        top = math.min(top, rect.top);
      }
    }
    return top;
  }

  void _advance() {
    if (_stepIndex == widget.steps.length - 1) {
      _dismiss();
    } else {
      _moveToStep(_stepIndex + 1);
    }
  }

  void _previous() {
    if (_stepIndex == 0) {
      _dismiss();
    } else {
      _moveToStep(_stepIndex - 1);
    }
  }

  void _moveToStep(int index) {
    if (_target == null || _finished) {
      return;
    }
    final target = _readTarget(widget.steps[index]);
    if (target == null) {
      _interrupt();
      return;
    }
    setState(() {
      _stepIndex = index;
      _target = target;
      _anchorTop = _readAnchorTop(target);
    });
    widget.logger.log(.debug, 'Feature discovery step ${index + 1} displayed');
  }

  void _dismiss() {
    if (_target == null || _finished) {
      return;
    }
    setState(() {
      _finished = true;
      _target = null;
    });
    widget.logger.log(.info, 'Feature discovery dismissed');
    widget.onDismissed();
  }

  void _interrupt() {
    if (_finished || !widget.enabled) {
      return;
    }
    setState(() {
      _finished = true;
      _target = null;
    });
    widget.logger.log(
      .debug,
      'Feature discovery interrupted without acknowledgement',
    );
    widget.onInterrupted();
  }

  @override
  Widget build(BuildContext context) {
    final target = _target;
    _scheduleMeasurement();
    return PopScope<Object?>(
      canPop: target == null,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          _previous();
        }
      },
      child: Listener(
        onPointerDown: (_) {
          if (_target == null) {
            // Never show the hint late after the user has started interacting.
            if (widget.enabled) {
              _interrupt();
            } else {
              // Also remember input while the preferences are still loading.
              _finished = true;
            }
          }
        },
        child: Stack(
          key: _stageKey,
          fit: .expand,
          children: [
            widget.child,
            if (target != null)
              Positioned.fill(
                child: _FeatureDiscoveryOverlay(
                  target: target,
                  anchorTop: _anchorTop ?? target.top,
                  title: widget.steps[_stepIndex].title,
                  message: widget.steps[_stepIndex].message,
                  stepIndex: _stepIndex,
                  stepCount: widget.steps.length,
                  onNext: _advance,
                  onBack: _previous,
                  onDismiss: _dismiss,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _FeatureDiscoveryOverlay extends StatelessWidget {
  const _FeatureDiscoveryOverlay({
    required this.target,
    required this.anchorTop,
    required this.title,
    required this.message,
    required this.stepIndex,
    required this.stepCount,
    required this.onNext,
    required this.onBack,
    required this.onDismiss,
  });

  final Rect target;
  final double anchorTop;
  final String title;
  final String message;
  final int stepIndex;
  final int stepCount;
  final VoidCallback onNext;
  final VoidCallback onBack;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final padding = MediaQuery.paddingOf(context);
    final highlight = target.inflate(AppFeatureDiscoveryTokens.targetPadding);
    return CallbackShortcuts(
      bindings: <ShortcutActivator, VoidCallback>{
        const SingleActivator(LogicalKeyboardKey.escape): onDismiss,
        const SingleActivator(LogicalKeyboardKey.enter): onNext,
        const SingleActivator(LogicalKeyboardKey.space): onNext,
        const SingleActivator(LogicalKeyboardKey.arrowRight): onNext,
        const SingleActivator(LogicalKeyboardKey.arrowLeft): stepIndex > 0
            ? onBack
            : () {},
      },
      child: Focus(
        autofocus: true,
        child: BlockSemantics(
          child: GestureDetector(
            behavior: .opaque,
            excludeFromSemantics: true,
            onTap: onNext,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final width = math.min(
                  AppFeatureDiscoveryTokens.labelWidth,
                  math.max(
                    0.0,
                    constraints.maxWidth -
                        padding.horizontal -
                        AppSpacing.lg * 2,
                  ),
                );
                final left =
                    padding.left +
                    (constraints.maxWidth - padding.horizontal - width) / 2;
                final cardBottom =
                    anchorTop -
                    AppFeatureDiscoveryTokens.targetPadding -
                    AppFeatureDiscoveryTokens.labelGap;
                final bottom = constraints.maxHeight - cardBottom;
                final maxHeight = math.max(
                  0.0,
                  cardBottom - padding.top - AppSpacing.lg,
                );
                final pointerInset = math.min(
                  AppFeatureDiscoveryTokens.pointerInset,
                  width / 2,
                );
                final pointerStart = Offset(
                  highlight.center.dx.clamp(
                    left + pointerInset,
                    left + width - pointerInset,
                  ),
                  cardBottom + AppFeatureDiscoveryTokens.pointerGap,
                );
                return Stack(
                  children: [
                    Positioned.fill(
                      child: CustomPaint(
                        painter: _DiscoveryPainter(
                          highlight,
                          pointerStart,
                          MediaQuery.highContrastOf(context)
                              ? AppFeatureDiscoveryTokens.highContrastScrim
                              : AppFeatureDiscoveryTokens.scrim,
                        ),
                      ),
                    ),
                    Positioned(
                      left: left,
                      bottom: bottom,
                      width: width,
                      child: ConstrainedBox(
                        constraints: BoxConstraints(maxHeight: maxHeight),
                        child: _DiscoveryDialog(
                          child: _DiscoveryCard(
                            title: title,
                            message: message,
                            stepIndex: stepIndex,
                            stepCount: stepCount,
                            onNext: onNext,
                            onBack: onBack,
                            onDismiss: onDismiss,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _DiscoveryDialog extends StatelessWidget {
  const _DiscoveryDialog({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Semantics(
    container: true,
    explicitChildNodes: true,
    liveRegion: true,
    child: Material(
      color: context.colorScheme.surface,
      borderRadius: .circular(AppRadii.card),
      clipBehavior: .antiAlias,
      elevation: AppFeatureDiscoveryTokens.cardElevation,
      shadowColor: context.colorScheme.shadow,
      child: SingleChildScrollView(
        child: Padding(
          padding: AppFeatureDiscoveryTokens.cardPadding,
          child: child,
        ),
      ),
    ),
  );
}

class _DiscoveryPainter extends CustomPainter {
  const _DiscoveryPainter(this.target, this.pointerStart, this.scrimColor);

  final Rect target;
  final Offset pointerStart;
  final Color scrimColor;

  @override
  void paint(Canvas canvas, Size size) {
    final outline = RRect.fromRectAndRadius(
      target,
      Radius.circular(math.min(target.width, target.height) / 2),
    );
    final mask = Path()
      ..fillType = .evenOdd
      ..addRect(Offset.zero & size)
      ..addRRect(outline);
    canvas.drawPath(mask, Paint()..color = scrimColor);

    final outlinePaint = Paint()
      ..color = AppFeatureDiscoveryTokens.highlightColor
      ..strokeWidth = AppFeatureDiscoveryTokens.strokeWidth
      ..strokeCap = .round
      ..strokeJoin = .round
      ..style = .stroke;
    canvas.drawRRect(outline, outlinePaint);

    final tip = Offset(
      target.center.dx,
      target.top - AppFeatureDiscoveryTokens.pointerGap,
    );
    final middleY = (pointerStart.dy + tip.dy) / 2;
    final head = AppFeatureDiscoveryTokens.pointerHead;
    final pointer = Path()
      ..moveTo(pointerStart.dx, pointerStart.dy)
      ..cubicTo(pointerStart.dx, middleY, tip.dx, middleY, tip.dx, tip.dy)
      ..moveTo(tip.dx - head, tip.dy - head)
      ..lineTo(tip.dx, tip.dy)
      ..lineTo(tip.dx + head, tip.dy - head);
    canvas.drawPath(pointer, outlinePaint);
  }

  @override
  bool shouldRepaint(_DiscoveryPainter oldDelegate) =>
      oldDelegate.target != target ||
      oldDelegate.pointerStart != pointerStart ||
      oldDelegate.scrimColor != scrimColor;
}

class _DiscoveryProgress extends StatelessWidget {
  const _DiscoveryProgress({required this.stepIndex, required this.stepCount});

  final int stepIndex;
  final int stepCount;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: SizedBox(
      height: AppFeatureDiscoveryTokens.progressHeight,
      child: Row(
        children: List<Widget>.generate(
          stepCount,
          (index) => Expanded(
            child: Padding(
              padding: EdgeInsetsDirectional.only(
                end: index == stepCount - 1 ? 0 : AppSpacing.sm,
              ),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: index <= stepIndex
                      ? context.colorScheme.primary
                      : context.colorScheme.surfaceContainerHighest,
                  borderRadius: .circular(AppRadii.badge),
                ),
                child: const SizedBox.expand(),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

class _DiscoveryCard extends StatelessWidget {
  const _DiscoveryCard({
    required this.title,
    required this.message,
    required this.stepIndex,
    required this.stepCount,
    required this.onNext,
    required this.onBack,
    required this.onDismiss,
  });

  final String title;
  final String message;
  final int stepIndex;
  final int stepCount;
  final VoidCallback onNext;
  final VoidCallback onBack;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: .min,
    crossAxisAlignment: .stretch,
    children: [
      _DiscoveryProgress(stepIndex: stepIndex, stepCount: stepCount),
      const SizedBox(height: AppSpacing.xs),
      _DiscoveryHeader(
        stepIndex: stepIndex,
        stepCount: stepCount,
        onDismiss: onDismiss,
      ),
      const SizedBox(height: AppSpacing.xs),
      _DiscoveryDescription(title: title, message: message),
      const SizedBox(height: AppSpacing.md),
      _DiscoveryActions(
        stepIndex: stepIndex,
        stepCount: stepCount,
        onNext: onNext,
        onBack: onBack,
      ),
    ],
  );
}

class _DiscoveryHeader extends StatelessWidget {
  const _DiscoveryHeader({
    required this.stepIndex,
    required this.stepCount,
    required this.onDismiss,
  });

  final int stepIndex;
  final int stepCount;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: Text(
          context.l10n.discoveryStepProgress(stepIndex + 1, stepCount),
          style: AppFeatureDiscoveryTokens.metaStyleFor(context),
        ),
      ),
      const SizedBox(width: AppSpacing.md),
      Flexible(
        child: Align(
          alignment: AlignmentDirectional.centerEnd,
          child: AppTextButton(
            onPressed: onDismiss,
            style: AppFeatureDiscoveryTokens.skipStyleFor(context),
            child: Text(context.l10n.discoverySkip, textAlign: .center),
          ),
        ),
      ),
    ],
  );
}

class _DiscoveryDescription extends StatelessWidget {
  const _DiscoveryDescription({required this.title, required this.message});

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: .min,
    crossAxisAlignment: .stretch,
    children: [
      Semantics(
        header: true,
        child: Text(
          title,
          style: AppFeatureDiscoveryTokens.titleStyleFor(context),
        ),
      ),
      const SizedBox(height: AppSpacing.sm),
      Text(message, style: AppFeatureDiscoveryTokens.bodyStyleFor(context)),
    ],
  );
}

class _DiscoveryActions extends StatelessWidget {
  const _DiscoveryActions({
    required this.stepIndex,
    required this.stepCount,
    required this.onNext,
    required this.onBack,
  });

  final int stepIndex;
  final int stepCount;
  final VoidCallback onNext;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      if (stepIndex > 0) ...[
        Expanded(
          flex: 2,
          child: _DiscoveryActionButton(action: .back, onPressed: onBack),
        ),
        const SizedBox(width: AppSpacing.sm),
      ],
      Expanded(
        flex: 3,
        child: _DiscoveryActionButton(
          action: stepIndex == stepCount - 1 ? .done : .next,
          onPressed: onNext,
        ),
      ),
    ],
  );
}

enum _DiscoveryAction { back, next, done }

class _DiscoveryActionButton extends StatelessWidget {
  const _DiscoveryActionButton({required this.action, required this.onPressed});

  final _DiscoveryAction action;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final label = switch (action) {
      .back => context.l10n.discoveryBack,
      .next => context.l10n.discoveryNext,
      .done => context.l10n.discoveryDone,
    };
    final icon = Icon(switch (action) {
      .back => Icons.chevron_left_rounded,
      .next => Icons.chevron_right_rounded,
      .done => Icons.check_rounded,
    }, size: AppFeatureDiscoveryTokens.actionIconSize);
    final content = Row(
      mainAxisAlignment: .center,
      children: [
        if (action == .back) ...[icon, const SizedBox(width: AppSpacing.xs)],
        Flexible(child: Text(label, textAlign: .center)),
        if (action != .back) ...[const SizedBox(width: AppSpacing.xs), icon],
      ],
    );
    return action == .back
        ? AppSecondaryButton(
            onPressed: onPressed,
            style: AppFeatureDiscoveryTokens.backStyleFor(context),
            child: content,
          )
        : AppPrimaryButton(
            onPressed: onPressed,
            style: AppFeatureDiscoveryTokens.nextStyleFor(context),
            child: content,
          );
  }
}
