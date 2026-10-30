import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../shared/localization.dart';
import '../../../shared/theme/app_tokens.dart';
import '../../../shared/ui_kit/app_widgets.dart';
import '../../../shared/ui_kit/notice_snack_bar.dart';
import '../../settings/domain/settings_information.dart';
import 'paywall_screen.dart';
import 'subscription_bloc.dart';
import 'subscription_details_card.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  bool _openingOffer = false;
  bool _openingStore = false;

  SubscriptionBloc get bloc => context.read<SubscriptionBloc>();

  @override
  void initState() {
    super.initState();
    context.read<SubscriptionBloc>().add(const SubscriptionRefreshRequested());
  }

  Future<void> _upgrade() async {
    if (_openingOffer ||
        _openingStore ||
        bloc.state.busy ||
        bloc.state.isPremium) {
      return;
    }
    setState(() => _openingOffer = true);
    try {
      await Navigator.of(context).push<void>(
        MaterialPageRoute<void>(
          fullscreenDialog: true,
          builder: (_) => const PaywallScreen(),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _openingOffer = false);
      }
    }
  }

  Future<void> _cancelSubscription() async {
    if (_openingStore ||
        _openingOffer ||
        bloc.state.busy ||
        !bloc.state.isPremium ||
        bloc.state.details.environment != .store) {
      return;
    }
    setState(() => _openingStore = true);
    try {
      final opened = await context.read<SettingsInformation>().openLink(
        .storeSubscriptions,
      );
      if (mounted && !opened) {
        showAppNoticeSnackBar(
          context,
          context.l10n.externalLinkUnavailable,
          icon: Icons.info_outline_rounded,
        );
      }
    } finally {
      if (mounted) {
        setState(() => _openingStore = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<SubscriptionBloc, SubscriptionState>(
        builder: (context, state) {
          final busy = state.busy || _openingOffer || _openingStore;
          return Scaffold(
            appBar: AppBar(title: Text(context.l10n.subscription)),
            body: SafeArea(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: AppSizes.contentWidth,
                  ),
                  child: ListView(
                    padding: AppSpacing.page,
                    children: [
                      SubscriptionDetailsCard(
                        details: state.details,
                        onRestore: busy
                            ? null
                            : () => bloc.add(
                                const SubscriptionRestoreRequested(),
                              ),
                        onUpgrade: busy ? null : _upgrade,
                      ),
                      if (state.isPremium &&
                          state.details.environment == .store) ...[
                        const SizedBox(height: AppSpacing.md),
                        AppTextButton(
                          onPressed: busy ? null : _cancelSubscription,
                          child: Text(context.l10n.cancelSubscription),
                        ),
                      ],
                      if (state.busy)
                        const Padding(
                          padding: .all(AppSpacing.lg),
                          child: LinearProgressIndicator(),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      );
}
