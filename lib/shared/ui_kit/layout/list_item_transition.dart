import 'package:cashify/shared/theme/components/list_motion_tokens.dart';
import 'package:flutter/widgets.dart';

class AppListItemTransition extends StatelessWidget {
  const AppListItemTransition({
    super.key,
    required this.animation,
    required this.child,
    this.removing = false,
  });

  final Animation<double> animation;
  final Widget child;
  final bool removing;

  @override
  Widget build(BuildContext context) {
    final progress = animation.drive(CurveTween(curve: AppListMotion.curve));
    return IgnorePointer(
      ignoring: removing,
      child: ExcludeSemantics(
        excluding: removing,
        child: SizeTransition(
          sizeFactor: progress,
          alignment: .topCenter,
          child: FadeTransition(
            opacity: progress,
            child: SlideTransition(
              position: progress.drive(
                Tween<Offset>(
                  begin: removing
                      ? AppListMotion.exitOffset
                      : AppListMotion.entryOffset,
                  end: Offset.zero,
                ),
              ),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}
