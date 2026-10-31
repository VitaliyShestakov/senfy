import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:flutter/material.dart';

class AppSectionTitle extends StatelessWidget {
  const AppSectionTitle(this.title, {super.key, this.trailing});

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const .only(top: 24, bottom: 12),
    child: Row(
      children: [
        Expanded(child: Text(title, style: context.textTheme.titleMedium)),
        ?trailing,
      ],
    ),
  );
}
