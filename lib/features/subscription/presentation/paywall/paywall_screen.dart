import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:senfy/app/app_bloc.dart';
import 'package:senfy/core/app_language.dart';
import 'package:senfy/core/failures.dart';
import 'package:senfy/features/subscription/domain/subscription.dart';
import 'package:senfy/features/subscription/presentation/bloc/subscription_bloc.dart';
import 'package:senfy/features/subscription/presentation/subscription/subscription_screen.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/feedback/friendly_error.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:senfy/shared/ui_kit/buttons/app_primary_button.dart';
import 'package:senfy/shared/ui_kit/buttons/app_text_button.dart';
import 'package:senfy/shared/ui_kit/feedback/app_empty_state.dart';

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

class _PaywallScreenState extends State<PaywallScreen>
    with SingleTickerProviderStateMixin {
  bool _dismissed = false;
  bool _purchasing = false;
  _PaywallClosePhase _closePhase = .loading;
  AppLanguage? _language;
  Timer? _closeDelayTimer;
  int _presentationGeneration = 0;

  late final SubscriptionBloc bloc;
  late final AnimationController _closeCountdown;

  bool get _canDismiss => _closePhase == .available || bloc.state.error != null;

  @override
  void initState() {
    super.initState();
    bloc = context.read<SubscriptionBloc>();
    _closeCountdown = AnimationController(
      vsync: this,
      duration: _PaywallTokens.closeDelay,
      animationBehavior: .preserve,
    );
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
    _closeDelayTimer?.cancel();
    _closeCountdown.dispose();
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
            (!previous.isPremium && current.isPremium) ||
            (!previous.loadingOffering && current.loadingOffering) ||
            (previous.error != current.error && current.error != null),
        listener: _onSubscriptionChanged,
        builder: (context, state) => PopScope(
          canPop: !widget.startup && _canDismiss,
          onPopInvokedWithResult: (didPop, result) {
            if (!didPop) {
              _onCloseRequested();
            }
          },
          child: Scaffold(
            body: Stack(
              fit: .expand,
              children: [
                _PaywallContent(
                  key: ValueKey(_presentationGeneration),
                  state: state,
                  onReady: _onPaywallReady,
                  onStarted: _onPurchaseStarted,
                  onFinished: _onPurchaseFinished,
                  onFailure: _onPurchaseFailure,
                  onDismiss: _onSdkDismiss,
                ),
                Positioned(
                  top: 0,
                  right: 0,
                  child: SafeArea(
                    left: false,
                    bottom: false,
                    child: Padding(
                      padding: const .all(AppSpacing.sm),
                      child: _PaywallCloseButton(
                        countdown: _closeCountdown,
                        phase: _closePhase,
                        enabled: _canDismiss,
                        onPressed: _onCloseRequested,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );

  void _onCloseDelayElapsed() {
    _closeDelayTimer = null;
    if (mounted && _closePhase == .countdown) {
      setState(() => _closePhase = .available);
    }
  }

  void _onSubscriptionChanged(BuildContext context, SubscriptionState state) {
    if (state.isPremium) {
      dismiss();
      return;
    }

    _closeDelayTimer?.cancel();
    _closeDelayTimer = null;
    _closeCountdown.reset();
    setState(() {
      _closePhase = .loading;
      // A cached offering may be the same object after a retry. Recreate the
      // native view so its new observer receives a new impression as well.
      _presentationGeneration += 1;
    });
  }

  void _onPaywallReady() {
    if (!mounted ||
        _dismissed ||
        _closePhase != .loading ||
        bloc.state.loadingOffering ||
        bloc.state.error != null) {
      return;
    }

    setState(() => _closePhase = .countdown);
    // Availability follows elapsed time even if native presentation pauses
    // Flutter animation tickers. The controller only draws the progress ring.
    _closeDelayTimer = Timer(_PaywallTokens.closeDelay, _onCloseDelayElapsed);
    _closeCountdown.forward(from: 0);
  }

  void _onCloseRequested() {
    if (_canDismiss) {
      dismiss();
    }
  }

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

class _PaywallCloseButton extends StatelessWidget {
  const _PaywallCloseButton({
    required this.countdown,
    required this.phase,
    required this.enabled,
    required this.onPressed,
  });

  final Animation<double> countdown;
  final _PaywallClosePhase phase;
  final bool enabled;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final color = context.colorScheme.onSurface.withValues(
      alpha: _PaywallTokens.closeOpacity,
    );
    return IconButton(
      tooltip: context.l10n.close,
      onPressed: enabled ? onPressed : null,
      color: color,
      disabledColor: color,
      constraints: const BoxConstraints.tightFor(
        width: kMinInteractiveDimension,
        height: kMinInteractiveDimension,
      ),
      icon: enabled
          ? const Icon(Icons.close, size: AppSizes.icon)
          : SizedBox.square(
              dimension: AppSizes.icon,
              child: AnimatedBuilder(
                animation: countdown,
                builder: (context, child) => CircularProgressIndicator(
                  value: phase == .loading ? null : 1 - countdown.value,
                  strokeWidth: _PaywallTokens.countdownStrokeWidth,
                  color: color,
                ),
              ),
            ),
    );
  }
}

abstract final class _PaywallTokens {
  static const closeDelay = Duration(seconds: 5);
  static const countdownStrokeWidth = 2.0;
  static const closeOpacity = .45;
}

enum _PaywallClosePhase { loading, countdown, available }

class _PaywallContent extends StatelessWidget {
  const _PaywallContent({
    super.key,
    required this.state,
    required this.onReady,
    required this.onStarted,
    required this.onFinished,
    required this.onFailure,
    required this.onDismiss,
  });

  final SubscriptionState state;
  final VoidCallback onReady;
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
            title: context.l10n.senfyPremium,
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
      onReady: onReady,
      onStarted: onStarted,
      onFinished: onFinished,
      onFailure: onFailure,
      onDismiss: onDismiss,
    );
  }
}
