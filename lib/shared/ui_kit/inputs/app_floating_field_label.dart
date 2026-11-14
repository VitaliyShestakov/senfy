import 'package:material_ui/material_ui.dart';

class AppFloatingFieldLabel extends StatelessWidget {
  const AppFloatingFieldLabel({
    super.key,
    required this.text,
    required this.controller,
    required this.focusNode,
  });

  final String text;
  final TextEditingController controller;
  final FocusNode focusNode;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge([controller, focusNode]),
    builder: (context, _) => AnimatedSlide(
      offset: Offset(
        0,
        focusNode.hasFocus || controller.text.isNotEmpty ? -1 : 0,
      ),
      duration: kThemeAnimationDuration,
      child: Text(text),
    ),
  );
}
