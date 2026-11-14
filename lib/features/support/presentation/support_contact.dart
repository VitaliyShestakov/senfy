import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:senfy/features/support/domain/support_repository.dart';
import 'package:senfy/features/support/presentation/bloc/support_bloc.dart';
import 'package:senfy/features/support/presentation/support_message_sheet.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/components/sheet_header_tokens.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:senfy/shared/theme/foundations/neutral_surface_theme.dart';
import 'package:senfy/shared/ui_kit/feedback/notice_snack_bar.dart';

Future<void> contactSupport(BuildContext context) async {
  final repository = context.read<SupportRepository>();
  ModalRoute<bool>? route;
  final accepted = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    isDismissible: true,
    enableDrag: true,
    showDragHandle: false,
    shape: const RoundedRectangleBorder(
      borderRadius: AppSheetHeaderTokens.borderRadius,
    ),
    clipBehavior: .antiAlias,
    sheetAnimationStyle: AppMotion.quickSheet,
    backgroundColor: context.colorScheme.surface,
    constraints: const BoxConstraints(maxWidth: AppSizes.sheetWidth),
    builder: (sheetContext) {
      route = ModalRoute.of<bool>(sheetContext);
      return Theme(
        data: AppNeutralSurfaceTheme.build(sheetContext.theme),
        child: BlocProvider(
          create: (_) => SupportBloc(repository),
          child: const SupportMessageSheet(),
        ),
      );
    },
  );
  await route?.completed;
  if (accepted == true && context.mounted) {
    showAppNoticeSnackBar(
      context,
      context.l10n.supportMessageAccepted,
      icon: Icons.check_rounded,
    );
  }
}
