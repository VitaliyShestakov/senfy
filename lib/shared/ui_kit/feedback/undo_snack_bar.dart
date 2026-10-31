import 'dart:async';

import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/theme/components/snack_bar_motion_tokens.dart';
import 'package:cashify/shared/theme/components/undo_snack_bar_tokens.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:cashify/shared/ui_kit/feedback/animated_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void showAppUndoSnackBar(
  BuildContext context, {
  required String message,
  required String actionLabel,
  required VoidCallback onUndo,
}) {
  final messenger = ScaffoldMessenger.of(context);
  final countdown = _UndoCountdown();
  final primary = context.colorScheme.primary;
  final messageStyle = AppUndoSnackBarTokens.messageStyleFor(context);
  messenger.clearSnackBars();
  final controller = messenger.showSnackBar(
    AppAnimatedSnackBar(
      behavior: .floating,
      backgroundColor: AppUndoSnackBarTokens.backgroundFor(context),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: .circular(AppRadii.card),
        side: BorderSide(color: AppUndoSnackBarTokens.outlineFor(context)),
      ),
      margin: const .fromLTRB(AppSpacing.lg, 0, AppSpacing.lg, AppSpacing.md),
      padding: const .fromLTRB(
        AppSpacing.md,
        AppSpacing.sm,
        AppSpacing.sm,
        AppSpacing.sm,
      ),
      duration: AppUndoSnackBarTokens.duration,
      persist: false,
      onVisible: countdown.start,
      actionOverflowThreshold: .4,
      content: Row(
        children: [
          _UndoCountdownIndicator(countdown: countdown),
          const SizedBox(width: AppSpacing.md),
          Expanded(child: Text(message, style: messageStyle)),
        ],
      ),
      action: SnackBarAction(
        label: actionLabel,
        textColor: primary,
        backgroundColor: AppColors.transparent,
        onPressed: onUndo,
      ),
    ),
    snackBarAnimationStyle: AppSnackBarMotion.style,
  );
  unawaited(controller.closed.then<void>((_) => countdown.dispose()));
}

/// A monotonic clock shared across ScaffoldMessenger's route transitions.
/// It starts when the snackbar is visible, rather than while it is queued.
class _UndoCountdown extends ValueNotifier<int> {
  _UndoCountdown() : super(AppUndoSnackBarTokens.duration.inSeconds);

  final Stopwatch _elapsed = .new();
  Timer? _timer;
  bool _started = false;
  bool _disposed = false;

  bool get started => _started;

  Duration get remaining {
    final microseconds =
        AppUndoSnackBarTokens.duration.inMicroseconds -
        _elapsed.elapsedMicroseconds;
    return Duration(microseconds: microseconds > 0 ? microseconds : 0);
  }

  double get fraction =>
      remaining.inMicroseconds / AppUndoSnackBarTokens.duration.inMicroseconds;

  void start() {
    if (_started || _disposed) {
      return;
    }
    _started = true;
    _elapsed.start();
    _timer = Timer.periodic(const Duration(seconds: 1), _onTick);
    notifyListeners();
  }

  void _onTick(Timer timer) {
    final remaining =
        AppUndoSnackBarTokens.duration.inMilliseconds -
        _elapsed.elapsedMilliseconds;
    value = remaining <= 0
        ? 0
        : (remaining / Duration.millisecondsPerSecond).ceil();
    if (value == 0) {
      timer.cancel();
    }
  }

  @override
  void dispose() {
    if (_disposed) {
      return;
    }
    _disposed = true;
    _timer?.cancel();
    _elapsed.stop();
    super.dispose();
  }
}

class _UndoCountdownIndicator extends StatelessWidget {
  const _UndoCountdownIndicator({required this.countdown});

  final _UndoCountdown countdown;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<int>(
    valueListenable: countdown,
    builder: (context, seconds, child) => Semantics(
      container: true,
      liveRegion: false,
      label: context.l10n.undoSecondsRemaining(seconds),
      child: ExcludeSemantics(
        child: SizedBox.square(
          dimension: AppUndoSnackBarTokens.countdownSize,
          child: Stack(
            alignment: .center,
            children: [
              SizedBox.expand(
                child: _UndoCountdownProgress(countdown: countdown),
              ),
              Text(
                NumberFormat.decimalPattern(context.localeName).format(seconds),
                style: AppUndoSnackBarTokens.countdownStyleFor(context),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class _UndoCountdownProgress extends StatefulWidget {
  const _UndoCountdownProgress({required this.countdown});

  final _UndoCountdown countdown;

  @override
  State<_UndoCountdownProgress> createState() => _UndoCountdownProgressState();
}

class _UndoCountdownProgressState extends State<_UndoCountdownProgress>
    with SingleTickerProviderStateMixin {
  late final AnimationController _progress;

  @override
  void initState() {
    super.initState();
    _progress = AnimationController(
      vsync: this,
      value: widget.countdown.fraction,
      // This animation represents elapsed time and must keep its real duration.
      animationBehavior: .preserve,
    );
    widget.countdown.addListener(_synchronize);
    _synchronize();
  }

  @override
  void didUpdateWidget(_UndoCountdownProgress oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.countdown != widget.countdown) {
      oldWidget.countdown.removeListener(_synchronize);
      widget.countdown.addListener(_synchronize);
      _progress.stop();
      _synchronize();
    }
  }

  void _synchronize() {
    final countdown = widget.countdown;
    if (!countdown.started) {
      _progress.value = 1;
    } else if (countdown.remaining == Duration.zero) {
      _progress.value = 0;
    } else if (!_progress.isAnimating) {
      // A new scaffold resumes the same clock instead of starting five seconds
      // again. Digit updates never restart an in-progress animation.
      _progress.value = countdown.fraction;
      _progress.animateTo(
        0,
        duration: countdown.remaining,
        curve: Curves.linear,
      );
    }
  }

  @override
  void dispose() {
    widget.countdown.removeListener(_synchronize);
    _progress.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _progress,
    builder: (context, child) => CircularProgressIndicator(
      value: _progress.value,
      strokeWidth: AppUndoSnackBarTokens.progressWidth,
      color: context.colorScheme.primary,
      backgroundColor: context.colorScheme.primary.withValues(alpha: .12),
    ),
  );
}
