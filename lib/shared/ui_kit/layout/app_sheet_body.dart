import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';

class AppSheetBody extends StatelessWidget {
  const AppSheetBody({
    super.key,
    required this.child,
    this.header,
    this.footer,
  });

  final Widget child;
  final Widget? header;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final content = SingleChildScrollView(
      padding: const .fromLTRB(24, 12, 24, 24),
      child: child,
    );

    return Padding(
      padding: .only(bottom: context.viewInsets.bottom),
      child: SafeArea(
        child: header == null && footer == null
            ? content
            : Column(
                mainAxisSize: .min,
                children: [
                  if (header != null) ...[
                    Padding(
                      padding: const .symmetric(
                        horizontal: AppSpacing.xxl,
                        vertical: AppSpacing.md,
                      ),
                      child: header,
                    ),
                    const Divider(),
                  ],
                  Flexible(child: content),
                  if (footer != null) ...[
                    const Divider(),
                    Padding(
                      padding: const .symmetric(
                        horizontal: AppSpacing.xxl,
                        vertical: AppSpacing.sm,
                      ),
                      child: footer,
                    ),
                  ],
                ],
              ),
      ),
    );
  }
}
