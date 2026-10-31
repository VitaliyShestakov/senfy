import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:flutter/material.dart';

class AppLoading extends StatelessWidget {
  const AppLoading({super.key});

  @override
  Widget build(BuildContext context) => Center(
    child: Semantics(
      label: context.l10n.loadingData,
      child: const CircularProgressIndicator(),
    ),
  );
}
