import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:senfy/features/companion/domain/companion_repository.dart';
import 'package:senfy/features/companion/presentation/backup/bloc/companion_backup_bloc.dart';
import 'package:senfy/features/subscription/domain/subscription.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/feedback/friendly_error.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:senfy/shared/ui_kit/buttons/app_primary_button.dart';
import 'package:senfy/shared/ui_kit/buttons/app_secondary_button.dart';
import 'package:senfy/shared/ui_kit/feedback/app_confirmation.dart';
import 'package:senfy/shared/ui_kit/feedback/app_message.dart';
import 'package:senfy/shared/ui_kit/layout/app_card.dart';

class CompanionBackupScreen extends StatelessWidget {
  const CompanionBackupScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) => CompanionBackupBloc(
      repository: context.read<CompanionRepository>(),
      backups: context.read<CompanionBackupRepository>(),
      access: context.read<PremiumAccessPolicy>(),
      now: context.read<CompanionClock>(),
    ),
    child: const _CompanionBackupView(),
  );
}

class _CompanionBackupView extends StatelessWidget {
  const _CompanionBackupView();

  @override
  Widget build(BuildContext context) =>
      BlocConsumer<CompanionBackupBloc, CompanionBackupState>(
        listener: (context, state) async {
          final bloc = context.read<CompanionBackupBloc>();
          if (state.candidate != null) {
            final confirmed = await showAppConfirmation(
              context,
              context.l10n.companionBackup,
              context.l10n.companionBackupConfirm,
              action: context.l10n.restoreBackup,
            );
            if (!bloc.isClosed) {
              bloc.add(
                confirmed
                    ? const CompanionBackupConfirmed()
                    : const CompanionBackupCancelled(),
              );
            }
          } else if (state.status == .failed) {
            showAppMessage(
              context,
              state.error == null
                  ? context.l10n.errorGeneric
                  : friendlyError(context, state.error!),
            );
          } else if (state.status == .exported) {
            showAppMessage(context, context.l10n.backupSaved);
          } else if (state.status == .restored) {
            showAppMessage(context, context.l10n.backupRestored);
          }
        },
        builder: (context, state) {
          final busy = state.status == .busy || state.candidate != null;
          return Scaffold(
            appBar: AppBar(title: Text(context.l10n.companionBackup)),
            body: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: AppSizes.sheetWidth,
                ),
                child: ListView(
                  padding: AppSpacing.page,
                  children: [
                    Icon(
                      Icons.pets_rounded,
                      size: 52,
                      color: context.colorScheme.primary,
                    ),
                    const SizedBox(height: AppSpacing.xxl),
                    Text(
                      context.l10n.companionBackup,
                      style: context.textTheme.headlineMedium,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(context.l10n.companionBackupDescription),
                    const SizedBox(height: AppSpacing.xxl),
                    AppCard(
                      child: Column(
                        crossAxisAlignment: .stretch,
                        children: [
                          AppPrimaryButton(
                            onPressed: busy
                                ? null
                                : () => context.read<CompanionBackupBloc>().add(
                                    const CompanionBackupExported(),
                                  ),
                            child: Text(context.l10n.saveBackup),
                          ),
                          const SizedBox(height: AppSpacing.md),
                          AppSecondaryButton(
                            onPressed: busy
                                ? null
                                : () => context.read<CompanionBackupBloc>().add(
                                    const CompanionBackupPicked(),
                                  ),
                            child: Text(context.l10n.restoreBackup),
                          ),
                          if (busy) ...[
                            const SizedBox(height: AppSpacing.lg),
                            const LinearProgressIndicator(),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    Text(
                      context.l10n.onIphoneSavedBackupsAreInFiles,
                      style: context.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
}
