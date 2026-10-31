import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:flutter/material.dart';

class AppBrandMark extends StatelessWidget {
  const AppBrandMark({super.key, this.size = 40});

  final double size;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: .circular(size * .3),
    child: Image.asset(
      'assets/brand/icon.png',
      width: size,
      height: size,
      semanticLabel: context.l10n.appName,
    ),
  );
}
