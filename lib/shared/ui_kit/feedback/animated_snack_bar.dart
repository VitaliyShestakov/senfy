import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/theme/components/snack_bar_motion_tokens.dart';

/// Animates the entire native surface over the messenger's full timeline.
/// Material 3's short opacity interval is disabled on the inner SnackBar only.
class AppAnimatedSnackBar extends SnackBar {
  const AppAnimatedSnackBar({
    super.key,
    required super.content,
    super.backgroundColor,
    super.elevation,
    super.margin,
    super.padding,
    super.width,
    super.shape,
    super.hitTestBehavior,
    super.behavior,
    super.action,
    super.actionOverflowThreshold,
    super.showCloseIcon,
    super.closeIconColor,
    super.duration,
    super.persist,
    super.animation,
    super.onVisible,
    super.dismissDirection,
    super.clipBehavior,
  });

  // ScaffoldMessenger calls this framework override to attach its animation.
  // It copies SnackBar configuration rather than building a screen section.
  @override
  AppAnimatedSnackBar withAnimation(
    Animation<double> newAnimation, {
    Key? fallbackKey,
  }) => AppAnimatedSnackBar(
    key: key ?? fallbackKey,
    content: content,
    backgroundColor: backgroundColor,
    elevation: elevation,
    margin: margin,
    padding: padding,
    width: width,
    shape: shape,
    hitTestBehavior: hitTestBehavior,
    behavior: behavior,
    action: action,
    actionOverflowThreshold: actionOverflowThreshold,
    showCloseIcon: showCloseIcon,
    closeIconColor: closeIconColor,
    duration: duration,
    persist: persist,
    animation: newAnimation,
    onVisible: onVisible,
    dismissDirection: dismissDirection,
    clipBehavior: clipBehavior,
  );

  @override
  State<AppAnimatedSnackBar> createState() => _AppAnimatedSnackBarState();
}

class _AppAnimatedSnackBarState extends State<AppAnimatedSnackBar> {
  late CurvedAnimation _progress;
  bool _wasVisible = false;

  @override
  void initState() {
    super.initState();
    _attachAnimation();
  }

  @override
  void didUpdateWidget(AppAnimatedSnackBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.animation != widget.animation) {
      oldWidget.animation?.removeStatusListener(_onStatus);
      _progress.dispose();
      _attachAnimation();
    }
  }

  void _attachAnimation() {
    final animation = widget.animation!;
    _progress = CurvedAnimation(
      parent: animation,
      curve: AppSnackBarMotion.curve,
      reverseCurve: AppSnackBarMotion.reverseCurve,
    );
    animation.addStatusListener(_onStatus);
    if (animation.isCompleted) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _notifyVisible();
        }
      });
    }
  }

  void _onStatus(AnimationStatus status) {
    if (status == .completed) {
      _notifyVisible();
    }
  }

  void _notifyVisible() {
    if (!_wasVisible) {
      _wasVisible = true;
      widget.onVisible?.call();
    }
  }

  @override
  void dispose() {
    widget.animation?.removeStatusListener(_onStatus);
    _progress.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Preserve native actions, swipe dismissal, accessibility and Hero travel.
    // ScaffoldMessenger still owns timing, queuing and the animation controller.
    final surface = SnackBar(
      content: widget.content,
      backgroundColor: widget.backgroundColor,
      elevation: widget.elevation,
      margin: widget.margin,
      padding: widget.padding,
      width: widget.width,
      shape: widget.shape,
      hitTestBehavior: widget.hitTestBehavior,
      behavior: widget.behavior,
      action: widget.action,
      actionOverflowThreshold: widget.actionOverflowThreshold,
      showCloseIcon: widget.showCloseIcon,
      closeIconColor: widget.closeIconColor,
      duration: widget.duration,
      persist: widget.persist,
      animation: const AlwaysStoppedAnimation<double>(1),
      dismissDirection: widget.dismissDirection,
      clipBehavior: widget.clipBehavior,
    );
    if (AppSnackBarMotion.reduceMotionFor(context)) {
      return surface;
    }
    return FadeTransition(
      opacity: _progress,
      child: SlideTransition(
        position: _progress.drive(
          Tween<Offset>(begin: AppSnackBarMotion.offset, end: Offset.zero),
        ),
        child: surface,
      ),
    );
  }
}
