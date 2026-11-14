import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/ui_kit/buttons/app_primary_button.dart';
import 'package:senfy/shared/ui_kit/feedback/app_empty_state.dart';

class AppErrorState extends StatelessWidget {
  const AppErrorState({
    super.key,
    required this.title,
    required this.message,
    required this.onRetry,
  });

  final String title;
  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => AppEmptyState(
    icon: Icons.error_outline,
    title: title,
    message: message,
    action: AppPrimaryButton(
      onPressed: onRetry,
      child: Text(context.l10n.retry),
    ),
  );
}
