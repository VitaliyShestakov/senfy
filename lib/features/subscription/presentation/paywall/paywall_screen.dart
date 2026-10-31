import 'package:cashify/app/app_bloc.dart';
import 'package:cashify/core/app_language.dart';
import 'package:cashify/core/failures.dart';
import 'package:cashify/features/settings/presentation/legal/legal_document_links.dart';
import 'package:cashify/features/subscription/domain/subscription.dart';
import 'package:cashify/features/subscription/presentation/bloc/subscription_bloc.dart';
import 'package:cashify/features/subscription/presentation/subscription/subscription_screen.dart';
import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/feedback/friendly_error.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:cashify/shared/ui_kit/buttons/app_primary_button.dart';
import 'package:cashify/shared/ui_kit/buttons/app_text_button.dart';
import 'package:cashify/shared/ui_kit/feedback/app_empty_state.dart';
import 'package:cashify/shared/ui_kit/layout/app_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Future<void> showPremium(BuildContext context, {PremiumFeature? feature}) {
  if (context.read<SubscriptionBloc>().state.isPremium) {
    return Navigator.of(context).push<void>(
      MaterialPageRoute<void>(builder: (_) => const SubscriptionScreen()),
    );
  }
  return Navigator.of(context).push<void>(
    MaterialPageRoute(
      fullscreenDialog: true,
      builder: (_) => PaywallScreen(feature: feature),
    ),
  );
}

class PaywallScreen extends StatefulWidget {
  const PaywallScreen({super.key, this.feature, this.startup = false});

  final PremiumFeature? feature;
  final bool startup;

  @override
  State<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends State<PaywallScreen> {
  bool _dismissed = false;
  bool _purchasing = false;
  AppLanguage? _language;

  late final SubscriptionBloc bloc;

  @override
  void initState() {
    super.initState();
    bloc = context.read<SubscriptionBloc>();
    if (widget.startup) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          context.read<AppBloc>().add(const AppPaywallPresented());
        }
      });
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final language = context.appLanguage;
    if (_language != language) {
      _language = language;
      bloc.add(SubscriptionOfferingRequested(language));
    }
  }

  @override
  void dispose() {
    if (_purchasing && !bloc.isClosed) {
      // Closing the view does not cancel the store transaction. Customer info
      // continues to update through the repository's app-wide listener.
      bloc.add(const SubscriptionUiFinished(.cancelled));
    }
    super.dispose();
  }

  void dismiss() {
    if (!mounted || _dismissed) {
      return;
    }
    _dismissed = true;
    if (widget.startup) {
      context.read<AppBloc>().add(const AppPaywallDismissed());
    } else {
      final navigator = Navigator.of(context);
      final route = ModalRoute.of(context);
      if (route?.isCurrent == true) {
        navigator.pop();
      } else if (route != null && route.isActive) {
        // A legal document may be above the paywall when customer info updates.
        // Remove this paywall without closing the document the user is reading.
        navigator.removeRoute(route);
      }
    }
  }

  @override
  Widget build(BuildContext context) =>
      BlocConsumer<SubscriptionBloc, SubscriptionState>(
        listenWhen: (previous, current) =>
            !previous.isPremium && current.isPremium,
        listener: (context, state) => dismiss(),
        builder: (context, state) => PopScope(
          canPop: !widget.startup,
          onPopInvokedWithResult: (didPop, result) {
            if (!didPop && widget.startup) {
              dismiss();
            }
          },
          child: Scaffold(
            body: SafeArea(
              child: Column(
                children: [
                  Padding(
                    padding: const .symmetric(
                      horizontal: AppSpacing.lg,
                      vertical: AppSpacing.sm,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Align(
                            alignment: .centerLeft,
                            child: AppTextButton(
                              onPressed: dismiss,
                              child: Text(context.l10n.continueFree),
                            ),
                          ),
                        ),
                        IconButton(
                          tooltip: context.l10n.close,
                          onPressed: dismiss,
                          icon: const Icon(Icons.close),
                        ),
                      ],
                    ),
                  ),
                  if (state.details.environment == .testStore)
                    Padding(
                      padding: const .symmetric(horizontal: AppSpacing.lg),
                      child: AppCard(
                        child: Text(context.l10n.subscriptionTestMode),
                      ),
                    ),
                  const Padding(
                    padding: .symmetric(
                      horizontal: AppSpacing.lg,
                      vertical: AppSpacing.md,
                    ),
                    child: _PremiumBenefits(),
                  ),
                  Expanded(
                    child: _PaywallContent(
                      state: state,
                      onStarted: _onPurchaseStarted,
                      onFinished: _onPurchaseFinished,
                      onFailure: _onPurchaseFailure,
                      onDismiss: _onSdkDismiss,
                    ),
                  ),
                  Padding(
                    padding: const .symmetric(horizontal: AppSpacing.lg),
                    child: Text(
                      context.l10n.subscriptionBillingDisclosure,
                      textAlign: .center,
                      style: context.textTheme.bodySmall,
                    ),
                  ),
                  AppLegalDocumentLinks(
                    enabled: !state.busy,
                    onRestore: () =>
                        bloc.add(const SubscriptionRestoreRequested()),
                  ),
                ],
              ),
            ),
          ),
        ),
      );

  void _onPurchaseStarted() {
    if (mounted) {
      _purchasing = true;
      bloc.add(const SubscriptionUiStarted());
    }
  }

  void _onPurchaseFinished(SubscriptionActionResult result) {
    if (mounted) {
      _purchasing = false;
      bloc.add(SubscriptionUiFinished(result));
    }
  }

  void _onPurchaseFailure(DomainFailure failure) {
    if (mounted) {
      _purchasing = false;
      bloc.add(SubscriptionUiFailed(failure));
    }
  }

  void _onSdkDismiss() {
    // Native completion alone does not prove entitlement access.
    // Keep the shell responsible for closing the paywall.
    if (mounted && bloc.state.isPremium) {
      dismiss();
    }
  }
}

class _PremiumBenefits extends StatelessWidget {
  const _PremiumBenefits();

  @override
  Widget build(BuildContext context) {
    final benefits = <({IconData icon, String text})>[
      (icon: Icons.block_rounded, text: context.l10n.premiumAdFreeDescription),
      (
        icon: Icons.category_outlined,
        text: context.l10n.premiumUnlimitedCategoriesTitle,
      ),
    ];
    return Column(
      crossAxisAlignment: .stretch,
      children: List<Widget>.generate(benefits.length, (index) {
        final benefit = benefits[index];
        return Padding(
          padding: .only(
            bottom: index == benefits.length - 1 ? 0 : AppSpacing.sm,
          ),
          child: Row(
            crossAxisAlignment: .start,
            children: [
              Icon(
                benefit.icon,
                color: context.colors.premium,
                size: AppSizes.icon,
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(benefit.text, style: context.textTheme.bodySmall),
              ),
            ],
          ),
        );
      }, growable: false),
    );
  }
}

class _PaywallContent extends StatelessWidget {
  const _PaywallContent({
    required this.state,
    required this.onStarted,
    required this.onFinished,
    required this.onFailure,
    required this.onDismiss,
  });

  final SubscriptionState state;
  final VoidCallback onStarted;

  final ValueChanged<SubscriptionActionResult> onFinished;
  final ValueChanged<DomainFailure> onFailure;

  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<SubscriptionBloc>();
    if (state.loadingOffering) {
      return const Center(child: CircularProgressIndicator());
    }
    final offering = state.offering;
    if (state.error != null || offering == null) {
      return Center(
        child: SingleChildScrollView(
          padding: AppSpacing.page,
          child: AppEmptyState(
            title: context.l10n.cashifyPremium,
            message: state.error == null
                ? context.l10n.subscriptionUnavailable
                : friendlyError(context, state.error!),
            action: Column(
              children: [
                AppPrimaryButton(
                  onPressed: state.busy
                      ? null
                      : () => bloc.add(
                          SubscriptionOfferingRequested(context.appLanguage),
                        ),
                  child: Text(context.l10n.retry),
                ),
                AppTextButton(
                  onPressed: state.busy
                      ? null
                      : () => bloc.add(const SubscriptionRestoreRequested()),
                  child: Text(context.l10n.restorePurchases),
                ),
              ],
            ),
          ),
        ),
      );
    }
    return bloc.ui.paywall(
      offeringId: offering.identifier,
      onStarted: onStarted,
      onFinished: onFinished,
      onFailure: onFailure,
      onDismiss: onDismiss,
    );
  }
}
