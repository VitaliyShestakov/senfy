import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:senfy/core/diagnostics/app_logger.dart';
import 'package:senfy/features/advertising/domain/interstitial_advertising.dart';
import 'package:senfy/features/subscription/domain/subscription.dart';

class GoogleInterstitialAdvertising
    with WidgetsBindingObserver
    implements InterstitialAdvertising {
  GoogleInterstitialAdvertising({
    required this.enabled,
    required this.deliveryMode,
    required this.iosUnitId,
    required this.androidUnitId,
    required this.frequency,
    required this.subscriptions,
    required this.initializeSdk,
    required this.logger,
  });

  static const _iosTestUnit = 'ca-app-pub-3940256099942544/4411468910';
  static const _androidTestUnit = 'ca-app-pub-3940256099942544/1033173712';
  static const _maxAdAge = Duration(minutes: 55);
  static const _consentRetryDelay = Duration(minutes: 1);
  static final _unitPattern = RegExp(r'^ca-app-pub-[0-9]{16}/[0-9]{10}$');

  final bool enabled;
  final AdDeliveryMode deliveryMode;
  final String iosUnitId;
  final String androidUnitId;
  final AdvertisingFrequencyStore frequency;
  final SubscriptionRepository subscriptions;
  final Future<void> Function() initializeSdk;
  final AppLogger logger;
  final StreamController<AdvertisingPrivacyOptions> _privacyChanges =
      .broadcast();
  AdvertisingPrivacyOptions _privacy = .unknown;
  StreamSubscription<PremiumStatus>? _premiumChanges;
  Future<void>? _starting;
  Future<void>? _priming;
  Future<bool>? _consentRefresh;
  Future<void> _recording = Future<void>.value();
  InterstitialAd? _ad;
  Stopwatch? _adAge;
  Stopwatch? _consentRetryAge;
  ConsentForm? _consentForm;
  Completer<void>? _presentationDone;
  bool _sdkStarted = false;
  bool _loading = false;
  bool _consentLoading = false;
  bool _needsConsent = true;
  bool _canRequestAds = false;
  bool _presenting = false;
  bool _closed = false;
  int _generation = 0;
  int _opportunity = 0;

  bool get _supported =>
      !kIsWeb &&
      (defaultTargetPlatform == .iOS || defaultTargetPlatform == .android);

  String? get _unitId {
    if (!_supported) {
      return null;
    }
    if (deliveryMode == .test) {
      return defaultTargetPlatform == .iOS ? _iosTestUnit : _androidTestUnit;
    }
    final id = (defaultTargetPlatform == .iOS ? iosUnitId : androidUnitId)
        .trim();
    return _unitPattern.hasMatch(id) ? id : null;
  }

  bool get _eligible =>
      !_closed &&
      enabled &&
      _supported &&
      _unitId != null &&
      switch (subscriptions.status) {
        .free || .expired => true,
        .unknown || .active => false,
      };

  bool get _adFresh =>
      _ad != null && _adAge != null && _adAge!.elapsed < _maxAdAge;

  @override
  AdvertisingPrivacyOptions get privacyOptions => _privacy;

  @override
  Stream<AdvertisingPrivacyOptions> watchPrivacyOptions() =>
      _privacyChanges.stream;

  @override
  Future<void> start() => _starting ??= _start();

  Future<void> _start() async {
    if (_closed) {
      return;
    }
    try {
      // The bootstrap also handles disabled/unsupported SDK initialization.
      await initializeSdk();
      if (_closed || !enabled || !_supported) {
        return;
      }
      if (_unitId == null) {
        logger.log(.warning, 'AdMob interstitial unit is missing or invalid');
        return;
      }
      _sdkStarted = true;
      WidgetsBinding.instance.addObserver(this);
      _premiumChanges = subscriptions.watchStatus().listen(
        _onPremiumChanged,
        onError: (Object error, StackTrace stackTrace) {
          _logFailure(
            'AdMob subscription observation failed',
            error,
            stackTrace,
          );
          _invalidateCached();
        },
      );
      await _prime();
    } catch (error, stackTrace) {
      _logFailure('AdMob interstitial startup failed', error, stackTrace);
    }
  }

  void _onPremiumChanged(PremiumStatus status) {
    if (status == .unknown) {
      logger.log(
        .debug,
        'AdMob requests deferred: subscription status unknown',
      );
    }
    if (!_eligible) {
      _invalidateCached();
    } else {
      unawaited(_prime());
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == .resumed) {
      unawaited(_prime());
    }
  }

  @override
  Future<void> afterOperationSaved({
    required bool Function() canPresent,
  }) async {
    final opportunity = ++_opportunity;
    final phase = await _advancePhase();
    bool allowed() => opportunity == _opportunity && _eligible && canPresent();
    if (phase == null || !_sdkStarted || !allowed() || _presenting) {
      logger.log(
        .debug,
        'AdMob opportunity skipped '
        '(phase: $phase, sdk: $_sdkStarted, eligible: $_eligible, '
        'subscription: ${subscriptions.status.name}, presenting: $_presenting)',
      );
      return;
    }
    try {
      if (_consentForm != null) {
        // Consent is shown only at this safe boundary, never over an editor.
        // Do not follow a consent dialog with an interstitial on the same save.
        await _showConsent(allowed);
      } else if (_needsConsent || !_canRequestAds) {
        logger.log(
          .debug,
          'AdMob opportunity deferred: waiting for UMP consent '
          '(required: $_needsConsent, canRequestAds: $_canRequestAds)',
        );
      } else if (phase == 0) {
        if (_adFresh &&
            await ConsentInformation.instance.canRequestAds() &&
            allowed()) {
          await _showAd();
        } else {
          logger.log(
            .debug,
            'AdMob opportunity skipped: no ready interstitial',
          );
        }
      } else {
        logger.log(.debug, 'AdMob opportunity deferred (phase: $phase)');
      }
    } catch (error, stackTrace) {
      _logFailure('AdMob operation boundary failed', error, stackTrace);
    } finally {
      unawaited(_prime());
    }
  }

  Future<int?> _advancePhase() {
    final result = Completer<int?>();
    _recording = _recording.then<void>((_) async {
      if (_closed) {
        result.complete(null);
        return;
      }
      try {
        final next = InterstitialFrequency.advance(await frequency.readPhase());
        await frequency.writePhase(next);
        result.complete(next);
      } catch (error, stackTrace) {
        _logFailure('AdMob frequency persistence failed', error, stackTrace);
        result.complete(null);
      }
    });
    return result.future;
  }

  Future<void> _prime() {
    if (!_sdkStarted || !_eligible || _presenting) {
      return Future<void>.value();
    }
    if (_priming case final pending?) {
      return pending;
    }
    final generation = _generation;
    return _priming ??= _primeSafely(generation).whenComplete(() {
      _priming = null;
      if (generation != _generation && _eligible && !_presenting) {
        unawaited(_prime());
      }
    });
  }

  Future<void> _primeSafely(int generation) async {
    try {
      await _refreshConsent();
      if (generation != _generation || !_eligible || _presenting) {
        return;
      }
      await _syncConsent();
      if (generation != _generation || !_eligible || _presenting) {
        return;
      }
      if (_needsConsent) {
        if (_consentForm == null &&
            !_consentLoading &&
            await ConsentInformation.instance.isConsentFormAvailable() &&
            generation == _generation &&
            !_presenting &&
            _eligible) {
          _loadConsentForm();
        }
      } else if (_canRequestAds) {
        await _loadAd();
      }
    } catch (error, stackTrace) {
      _logFailure('AdMob preparation failed', error, stackTrace);
    }
  }

  Future<void> _refreshConsent() async {
    if (_consentRetryAge case final retryAge?) {
      if (retryAge.elapsed < _consentRetryDelay) {
        return;
      }
      retryAge.stop();
      _consentRetryAge = null;
    }
    final pending = _consentRefresh ??= _requestConsentUpdate();
    var updated = false;
    try {
      updated = await pending;
    } finally {
      // Cache successful updates for this session, but let network or UMP
      // failures recover on a later resume/save without repeated requests.
      if (!updated && !_closed && identical(_consentRefresh, pending)) {
        _consentRefresh = null;
        _consentRetryAge = Stopwatch()..start();
      }
    }
  }

  Future<bool> _requestConsentUpdate() async {
    final result = Completer<bool>();
    ConsentInformation.instance.requestConsentInfoUpdate(
      ConsentRequestParameters(),
      () {
        if (!result.isCompleted) {
          result.complete(true);
        }
      },
      (error) {
        logger.log(
          .warning,
          'AdMob consent update failed (${error.errorCode})',
        );
        if (!result.isCompleted) {
          result.complete(false);
        }
      },
    );
    return result.future;
  }

  Future<void> _syncConsent() async {
    final info = ConsentInformation.instance;
    _canRequestAds = await info.canRequestAds();
    final status = await info.getConsentStatus();
    _needsConsent = status == .required;
    final options = switch (await info.getPrivacyOptionsRequirementStatus()) {
      .unknown => AdvertisingPrivacyOptions.unknown,
      .notRequired => AdvertisingPrivacyOptions.notRequired,
      .required => AdvertisingPrivacyOptions.required,
    };
    if (!_closed && _privacy != options) {
      _privacy = options;
      _privacyChanges.add(options);
    }
    logger.log(
      .debug,
      'AdMob consent status: ${status.name} '
      '(canRequestAds: $_canRequestAds, privacyOptions: ${options.name})',
    );
    if (!_canRequestAds || _needsConsent) {
      _discardAd();
    }
  }

  void _loadConsentForm() {
    _consentLoading = true;
    final generation = _generation;
    try {
      ConsentForm.loadConsentForm(
        (form) {
          if (generation == _generation) {
            _consentLoading = false;
          }
          if (_closed || generation != _generation || !_eligible) {
            unawaited(_disposeForm(form));
            return;
          }
          _consentForm = form;
        },
        (error) {
          if (generation == _generation) {
            _consentLoading = false;
          }
          logger.log(
            .warning,
            'AdMob consent form failed (${error.errorCode})',
          );
        },
      );
    } catch (error, stackTrace) {
      if (generation == _generation) {
        _consentLoading = false;
      }
      _logFailure('AdMob consent form failed', error, stackTrace);
    }
  }

  Future<void> _loadAd() async {
    if (_loading || _adFresh || !_eligible || _presenting) {
      return;
    }
    _discardAd();
    _loading = true;
    final generation = _generation;
    try {
      await InterstitialAd.load(
        adUnitId: _unitId!,
        request: const AdRequest(nonPersonalizedAds: true),
        adLoadCallback: InterstitialAdLoadCallback(
          onAdLoaded: (ad) {
            if (generation == _generation) {
              _loading = false;
            }
            if (_closed ||
                generation != _generation ||
                !_eligible ||
                !_canRequestAds ||
                _needsConsent ||
                _presenting) {
              unawaited(_disposeAd(ad));
              return;
            }
            _ad = ad;
            _adAge = Stopwatch()..start();
            logger.log(
              .debug,
              'AdMob interstitial loaded (${deliveryMode.name})',
            );
          },
          onAdFailedToLoad: (error) {
            if (generation == _generation) {
              _loading = false;
            }
            logger.log(
              .warning,
              'AdMob interstitial load failed '
              '(code: ${error.code}, domain: ${error.domain})',
            );
          },
        ),
      );
    } catch (error, stackTrace) {
      if (generation == _generation) {
        _loading = false;
      }
      _logFailure('AdMob interstitial load failed', error, stackTrace);
    }
  }

  Future<void> _showAd() async {
    final ad = _ad;
    if (ad == null || !_eligible || _presenting) {
      return;
    }
    _ad = null;
    _adAge = null;
    _presenting = true;
    final done = Completer<void>();
    _presentationDone = done;
    void finish() {
      if (!done.isCompleted) {
        done.complete();
      }
    }

    ad.fullScreenContentCallback = FullScreenContentCallback<InterstitialAd>(
      onAdShowedFullScreenContent: (_) =>
          logger.log(.info, 'AdMob interstitial presented'),
      onAdDismissedFullScreenContent: (_) => finish(),
      onAdFailedToShowFullScreenContent: (_, error) {
        logger.log(
          .warning,
          'AdMob interstitial show failed '
          '(code: ${error.code}, domain: ${error.domain})',
        );
        finish();
      },
    );
    try {
      await ad.show();
      await done.future;
    } finally {
      await _disposeAd(ad);
      _presentationDone = null;
      _presenting = false;
    }
  }

  Future<void> _showConsent(bool Function() canPresent) async {
    final form = _consentForm;
    if (form == null || !canPresent() || _presenting) {
      return;
    }
    _consentForm = null;
    _presenting = true;
    final done = Completer<void>();
    _presentationDone = done;
    try {
      form.show((error) {
        if (error != null) {
          logger.log(
            .warning,
            'AdMob consent presentation failed (${error.errorCode})',
          );
        }
        if (!done.isCompleted) {
          done.complete();
        }
      });
      await done.future;
    } finally {
      await _disposeForm(form);
      _presentationDone = null;
      _presenting = false;
      if (!_closed) {
        await _syncConsent();
      }
    }
  }

  @override
  Future<AdvertisingPrivacyResult> showPrivacyOptions({
    required bool Function() canPresent,
  }) async {
    if (_closed || !_sdkStarted || _presenting || !canPresent()) {
      return .unavailable;
    }
    _presenting = true;
    _invalidateCached();
    final done = Completer<void>();
    _presentationDone = done;
    var failed = false;
    try {
      // Recheck the user's privacy options without granting consent or
      // requesting an ad as part of this action.
      await _refreshConsent();
      if (_closed || !canPresent()) {
        return .unavailable;
      }
      await _syncConsent();
      if (_privacy == .notRequired) {
        return .notRequired;
      }
      if (_privacy != .required || _closed || !canPresent()) {
        return .unavailable;
      }
      await ConsentForm.showPrivacyOptionsForm((error) {
        if (error != null) {
          failed = true;
          logger.log(
            .warning,
            'AdMob privacy options failed (${error.errorCode})',
          );
        }
        if (!done.isCompleted) {
          done.complete();
        }
      });
      await done.future;
      if (!_closed) {
        await _syncConsent();
      }
      return failed ? .failed : .completed;
    } catch (error, stackTrace) {
      _logFailure('AdMob privacy options failed', error, stackTrace);
      return .failed;
    } finally {
      _presentationDone = null;
      _presenting = false;
      unawaited(_prime());
    }
  }

  void _invalidateCached() {
    _generation++;
    _loading = false;
    _consentLoading = false;
    _discardAd();
    final form = _consentForm;
    _consentForm = null;
    if (form != null) {
      unawaited(_disposeForm(form));
    }
  }

  void _discardAd() {
    final ad = _ad;
    _ad = null;
    _adAge?.stop();
    _adAge = null;
    if (ad != null) {
      unawaited(_disposeAd(ad));
    }
  }

  Future<void> _disposeAd(InterstitialAd ad) async {
    try {
      await ad.dispose();
    } catch (error, stackTrace) {
      _logFailure('AdMob ad disposal failed', error, stackTrace);
    }
  }

  Future<void> _disposeForm(ConsentForm form) async {
    try {
      await form.dispose();
    } catch (error, stackTrace) {
      _logFailure('AdMob consent disposal failed', error, stackTrace);
    }
  }

  void _logFailure(String message, Object error, StackTrace stackTrace) =>
      logger.log(.warning, message, error: error, stackTrace: stackTrace);

  @override
  Future<void> close() async {
    if (_closed) {
      return;
    }
    _closed = true;
    _consentRetryAge?.stop();
    _opportunity++;
    _invalidateCached();
    WidgetsBinding.instance.removeObserver(this);
    await _premiumChanges?.cancel();
    final done = _presentationDone;
    if (done != null && !done.isCompleted) {
      done.complete();
    }
    await _recording;
    await _privacyChanges.close();
  }
}
