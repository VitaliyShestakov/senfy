import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:senfy/shared/ui_kit/layout/app_card.dart';

class AppEmptyState extends StatelessWidget {
  const AppEmptyState({
    super.key,
    required this.title,
    required this.message,
    this.action,
    this.icon = Icons.receipt_long_outlined,
  });

  final String title;
  final String message;
  final Widget? action;
  final IconData icon;

  @override
  Widget build(BuildContext context) => AppCard(
    child: SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisSize: .min,
        children: [
          const SizedBox(height: 16),
          Container(
            padding: const .all(20),
            decoration: BoxDecoration(
              color: AppColors.brand.withValues(alpha: .09),
              shape: .circle,
            ),
            child: Icon(icon, color: AppColors.brand, size: 36),
          ),
          const SizedBox(height: 18),
          Text(title, textAlign: .center, style: context.textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(
            message,
            textAlign: .center,
            style: TextStyle(color: context.colorScheme.onSurfaceVariant),
          ),
          if (action != null)
            Padding(padding: const .only(top: 18), child: action),
          const SizedBox(height: 16),
        ],
      ),
    ),
  );
}
