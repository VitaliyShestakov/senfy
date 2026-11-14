import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:senfy/features/support/domain/support_repository.dart';
import 'package:senfy/features/support/presentation/bloc/support_bloc.dart';
import 'package:senfy/features/support/presentation/bloc/support_event.dart';
import 'package:senfy/features/support/presentation/bloc/support_state.dart';
import 'package:senfy/features/support/presentation/theme/support_message_tokens.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:senfy/shared/ui_kit/buttons/app_primary_button.dart';
import 'package:senfy/shared/ui_kit/buttons/app_secondary_button.dart';
import 'package:senfy/shared/ui_kit/inputs/app_text_field.dart';
import 'package:senfy/shared/ui_kit/layout/app_card.dart';
import 'package:senfy/shared/ui_kit/layout/sheet_header.dart';

class SupportMessageSheet extends StatefulWidget {
  const SupportMessageSheet({super.key});

  @override
  State<SupportMessageSheet> createState() => _SupportMessageSheetState();
}

class _SupportMessageSheetState extends State<SupportMessageSheet> {
  final TextEditingController _email = .new();
  final TextEditingController _message = .new();

  @override
  void dispose() {
    _email.dispose();
    _message.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => BlocConsumer<SupportBloc, SupportState>(
    listener: (context, state) {
      if (state.status == .accepted &&
          ModalRoute.of(context)?.isCurrent == true) {
        Navigator.pop<bool>(context, true);
      }
    },
    builder: (context, state) {
      final sending = state.status == .sending;
      final failure = state.failure;
      final l10n = context.l10n;
      final nextAllowedAt = state.nextAllowedAt;
      final bloc = context.read<SupportBloc>();
      return Padding(
        padding: .only(bottom: context.viewInsets.bottom),
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: .min,
              crossAxisAlignment: .stretch,
              children: [
                AppSheetHeader(
                  title: l10n.contactSupport,
                  onClose: () => Navigator.pop(context),
                  padding: AppSupportMessageTokens.headerPadding,
                ),
                Padding(
                  padding: const .fromLTRB(
                    AppSpacing.xxl,
                    0,
                    AppSpacing.xxl,
                    AppSpacing.xxl,
                  ),
                  child: Column(
                    crossAxisAlignment: .stretch,
                    children: [
                      Text(
                        l10n.supportMessageIntro,
                        style: context.textTheme.bodyLarge,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      AppTextField(
                        controller: _email,
                        enabled: !sending,
                        keyboardType: TextInputType.emailAddress,
                        textDirection: .ltr,
                        textInputAction: .next,
                        autocorrect: false,
                        maxLength: SupportReplyEmail.maxLength,
                        maxLines: 1,
                        style: context.textTheme.bodyLarge,
                        onChanged: (value) =>
                            bloc.add(SupportEmailChanged(value)),
                        decoration: InputDecoration(
                          labelText: l10n.supportEmailLabel,
                          hintText: l10n.supportEmailHint,
                          prefixIcon: const Icon(Icons.mail_outline_rounded),
                          counterText: '',
                          errorText: failure == .invalidEmail
                              ? l10n.supportEmailInvalid
                              : null,
                          errorMaxLines: 3,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      AppTextField(
                        controller: _message,
                        enabled: !sending,
                        keyboardType: TextInputType.multiline,
                        minLines: 4,
                        maxLines: 7,
                        maxLength: SupportRepository.maxMessageLength,
                        style: context.textTheme.bodyLarge,
                        onChanged: (value) =>
                            bloc.add(SupportMessageChanged(value)),
                        decoration: InputDecoration(
                          hintText: l10n.supportMessageHint,
                          alignLabelWithHint: true,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        l10n.supportReplyHint,
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: context.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        nextAllowedAt == null
                            ? l10n.supportCooldownHint
                            : l10n.supportCooldownUntil(
                                DateFormat.Hm(context.localeName)
                                    .format(nextAllowedAt.toLocal()),
                              ),
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: context.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      if (state.availability == .checking) ...[
                        const SizedBox(height: AppSpacing.sm),
                        const LinearProgressIndicator(),
                      ],
                      if (state.availability == .unavailable ||
                          state.availability == .retrying) ...[
                        const SizedBox(height: AppSpacing.md),
                        _SupportConnectionNotice(
                          checking: state.availability == .retrying,
                          onRetry: () => bloc.add(const SupportOpened()),
                        ),
                      ],
                      if (failure != null && failure != .invalidEmail) ...[
                        const SizedBox(height: AppSpacing.md),
                        Semantics(
                          liveRegion: true,
                          child: Text(
                            switch (failure) {
                              .invalidEmail => l10n.supportEmailInvalid,
                              .invalidMessage => l10n.supportMessageInvalid,
                              .network => l10n.supportMessageNetwork,
                              .rateLimited => l10n.supportMessageRateLimited,
                              .unavailable => l10n.supportMessageUnavailable,
                            },
                            style: context.textTheme.bodyMedium?.copyWith(
                              color: context.colorScheme.error,
                            ),
                          ),
                        ),
                      ],
                      const SizedBox(height: AppSpacing.xl),
                      AppPrimaryButton.icon(
                        onPressed: state.canSend
                            ? () {
                                FocusScope.of(context).unfocus();
                                bloc.add(const SupportSendRequested());
                              }
                            : null,
                        icon: sending
                            ? SizedBox.square(
                                dimension: AppSizes.icon,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  semanticsLabel: l10n.supportMessageSending,
                                ),
                              )
                            : const Icon(Icons.send_rounded),
                        label: Text(
                          sending
                              ? l10n.supportMessageSending
                              : l10n.supportMessageSend,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

class _SupportConnectionNotice extends StatelessWidget {
  const _SupportConnectionNotice({
    required this.checking,
    required this.onRetry,
  });

  final bool checking;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Semantics(
    container: true,
    liveRegion: true,
    child: AppCard(
      padding: const .all(AppSpacing.lg),
      color: context.colorScheme.surfaceContainerLow,
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          Row(
            children: [
              ExcludeSemantics(
                child: Icon(
                  Icons.cloud_off_outlined,
                  size: AppSupportMessageTokens.connectionIconSize,
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  context.l10n.supportConnectionFailed,
                  style: AppSupportMessageTokens.connectionTitleFor(context),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            context.l10n.supportConnectionHint,
            style: AppSupportMessageTokens.connectionBodyFor(context),
          ),
          const SizedBox(height: AppSpacing.md),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: AppSecondaryButton.icon(
              onPressed: checking ? null : onRetry,
              style: AppSupportMessageTokens.retryStyleFor(context),
              icon: checking
                  ? SizedBox.square(
                      dimension: AppSupportMessageTokens.retryIconSize,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: context.colorScheme.onSurfaceVariant,
                      ),
                    )
                  : const Icon(Icons.refresh_rounded),
              label: Text(
                checking
                    ? context.l10n.supportConnectionChecking
                    : context.l10n.supportConnectionRetry,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
