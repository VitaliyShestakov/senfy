import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/components/sheet_header_tokens.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';

/// Centres simple titles and makes room for secondary actions when needed.
class AppSheetHeader extends StatelessWidget {
  const AppSheetHeader({
    super.key,
    required this.title,
    required this.onClose,
    this.trailing,
    this.secondaryAction,
    this.padding = AppSheetHeaderTokens.padding,
  });

  final String title;
  final VoidCallback? onClose;
  final Widget? trailing;
  final Widget? secondaryAction;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) => Padding(
    padding: padding,
    child: Row(
      children: [
        SizedBox.square(
          dimension: AppSheetHeaderTokens.actionSize,
          child: IconButton.outlined(
            tooltip: context.l10n.close,
            onPressed: onClose,
            style: AppSheetHeaderTokens.closeStyleFor(context),
            icon: const Icon(Icons.close_rounded),
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Semantics(
            header: true,
            child: Text(
              title,
              textAlign: secondaryAction == null ? .center : .start,
              style: AppSheetHeaderTokens.titleFor(context),
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        if (secondaryAction case final action?) ...[
          SizedBox.square(
            dimension: AppSheetHeaderTokens.actionSize,
            child: action,
          ),
          const SizedBox(width: AppSpacing.sm),
        ],
        SizedBox.square(
          dimension: AppSheetHeaderTokens.actionSize,
          child: trailing,
        ),
      ],
    ),
  );
}
