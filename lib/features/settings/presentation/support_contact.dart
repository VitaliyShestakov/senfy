import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../shared/localization.dart';
import '../../../shared/theme/app_tokens.dart';
import '../../../shared/theme/neutral_surface_theme.dart';
import '../../../shared/theme/sheet_header_tokens.dart';
import '../../../shared/ui_kit/notice_snack_bar.dart';
import '../../support/domain/support_repository.dart';
import '../../support/presentation/support_bloc.dart';
import '../../support/presentation/support_message_sheet.dart';

Future<void> contactSupport(BuildContext context) async {
  final repository = context.read<SupportRepository>();
  ModalRoute<bool>? route;
  final accepted = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    isDismissible: false,
    enableDrag: false,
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
