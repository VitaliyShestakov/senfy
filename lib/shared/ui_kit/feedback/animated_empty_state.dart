import 'package:cashify/shared/theme/components/list_motion_tokens.dart';
import 'package:flutter/widgets.dart';

enum _ListContent { empty, populated }

/// Keeps first/last-item changes smooth, including the surrounding card.
class AppAnimatedEmptyState extends StatelessWidget {
  const AppAnimatedEmptyState({
    super.key,
    required this.isEmpty,
    required this.emptyChild,
    required this.child,
  });

  final bool isEmpty;
  final Widget emptyChild;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (AppListMotion.reduceMotionFor(context)) {
      return isEmpty ? emptyChild : child;
    }
    return AnimatedSize(
      duration: AppListMotion.duration,
      curve: AppListMotion.curve,
      alignment: .topCenter,
      child: AnimatedSwitcher(
        duration: AppListMotion.duration,
        transitionBuilder: (child, animation) => AnimatedBuilder(
          animation: animation,
          child: child,
          builder: (context, child) => IgnorePointer(
            ignoring: animation.status == .reverse,
            child: ExcludeSemantics(
              excluding: animation.status == .reverse,
              child: FadeTransition(opacity: animation, child: child),
            ),
          ),
        ),
        layoutBuilder: (current, previous) => Stack(
          alignment: .topCenter,
          clipBehavior: .none,
          children: List<Widget>.generate(
            previous.length + 1,
            (index) => index < previous.length
                ? Positioned(top: 0, left: 0, right: 0, child: previous[index])
                : current ?? const SizedBox.shrink(),
            growable: false,
          ),
        ),
        child: KeyedSubtree(
          key: ValueKey<_ListContent>(isEmpty ? .empty : .populated),
          child: isEmpty ? emptyChild : child,
        ),
      ),
    );
  }
}
