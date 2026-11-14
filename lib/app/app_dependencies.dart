import 'package:senfy/app/advertising/google_mobile_ads_bootstrap.dart';
import 'package:senfy/app/config/app_build_configuration.dart';
import 'package:senfy/app/data/device_launch_preferences.dart';
import 'package:senfy/core/diagnostics/app_logger.dart';
import 'package:senfy/core/platform/feature_discovery_preferences.dart';
import 'package:senfy/core/platform/launch_preferences.dart';
import 'package:senfy/features/advertising/data/google_interstitial_advertising.dart';
import 'package:senfy/features/advertising/data/shared_preferences_advertising_frequency.dart';
import 'package:senfy/features/advertising/domain/interstitial_advertising.dart';
import 'package:senfy/features/companion/data/file_companion_repository.dart';
import 'package:senfy/features/companion/data/memory_companion_repository.dart';
import 'package:senfy/features/companion/domain/companion_repository.dart';
import 'package:senfy/features/ledger/data/backup_files.dart';
import 'package:senfy/features/ledger/data/database.dart';
import 'package:senfy/features/ledger/data/drift_ledger_repository.dart';
import 'package:senfy/features/ledger/data/file_backup_repository.dart';
import 'package:senfy/features/ledger/domain/backup_repository.dart';
import 'package:senfy/features/ledger/domain/ledger_repository.dart';
import 'package:senfy/features/ledger/domain/use_cases.dart';
import 'package:senfy/features/settings/data/device_settings_information.dart';
import 'package:senfy/features/settings/data/platform_native_app_appearance.dart';
import 'package:senfy/features/settings/domain/native_app_appearance.dart';
import 'package:senfy/features/settings/domain/settings_information.dart';
import 'package:senfy/features/subscription/data/device_review_access_preferences.dart';
import 'package:senfy/features/subscription/data/local_review_subscription_repository.dart';
import 'package:senfy/features/subscription/data/preview_subscription_repository.dart';
import 'package:senfy/features/subscription/data/revenue_cat_subscription_repository.dart';
import 'package:senfy/features/subscription/domain/premium_preview.dart';
import 'package:senfy/features/subscription/domain/review_access.dart';
import 'package:senfy/features/subscription/domain/subscription.dart';
import 'package:senfy/features/subscription/presentation/platform/revenue_cat_subscription_ui.dart';
import 'package:senfy/features/subscription/presentation/platform/subscription_ui.dart';
import 'package:senfy/features/support/data/firebase_support_repository.dart';
import 'package:senfy/features/support/domain/support_repository.dart';

/// The single composition root. Features only receive domain contracts.
class AppDependencies {
  AppDependencies({
    required this.ledger,
    required this.backups,
    required this.subscriptions,
    required this.launchPreferences,
    CompanionRepository? companion,
    this.companionBackups = const FileCompanionBackupRepository(),
    this.now = DateTime.now,
    this.logger = const NoopAppLogger(),
    this.discoveryPreferences = const DisabledFeatureDiscoveryPreferences(),
    this.database,
    this.subscriptionUi = const UnavailableSubscriptionUi(),
    this.premiumPreview,
    this.reviewAccess,
    this.advertising = const DisabledInterstitialAdvertising(),
    this.settingsInformation = const UnavailableSettingsInformation(),
    this.nativeAppearance = const NoopNativeAppAppearance(),
    this.support = const UnavailableSupportRepository(),
  }) : companion = companion ?? MemoryCompanionRepository();

  factory AppDependencies.fromConfiguration(
    AppBuildConfiguration configuration, {
    AppLogger logger = const NoopAppLogger(),
    Future<void> Function()? initializeFirebase,
  }) {
    final database = SenfyDatabase();
    final preferences = DeviceLaunchPreferences();
    final storeSubscriptions = RevenueCatSubscriptionRepository(
      configuration.revenueCat,
    );
    final preview = configuration.environment == .dev
        ? PreviewSubscriptionRepository(storeSubscriptions)
        : null;
    final SubscriptionRepository storeAccess = preview ?? storeSubscriptions;
    final localReview = configuration.reviewAccess.enabled
        ? LocalReviewSubscriptionRepository(
            storeAccess,
            configuration: configuration.reviewAccess,
            preferences: DeviceReviewAccessPreferences(
              environment: configuration.environment,
            ),
            hasActivePaywall: () => storeSubscriptions.hasActivePaywall,
          )
        : null;
    final SubscriptionRepository subscriptions = localReview ?? storeAccess;
    final adsBootstrap = GoogleMobileAdsBootstrap(
      configuration: configuration.admob,
      logger: logger,
    );
    return AppDependencies(
      database: database,
      companion: FileCompanionRepository(
        environment: configuration.environment,
      ),
      ledger: DriftLedgerRepository(
        database,
        PremiumAccessPolicy(() => subscriptions.status),
      ),
      backups: const FileBackupRepository(BackupFiles()),
      subscriptions: subscriptions,
      subscriptionUi: RevenueCatSubscriptionUi(
        storeSubscriptions,
        access: subscriptions,
      ),
      premiumPreview: preview,
      reviewAccess: localReview,
      launchPreferences: preferences,
      discoveryPreferences: preferences,
      logger: logger,
      settingsInformation: DeviceSettingsInformation(
        legal: configuration.legal,
        logger: logger,
      ),
      nativeAppearance: PlatformNativeAppAppearance(logger: logger),
      support: FirebaseSupportRepository(
        initializeFirebase: initializeFirebase ?? () async {},
        logger: logger,
      ),
      advertising: GoogleInterstitialAdvertising(
        enabled: configuration.admob.enabled,
        deliveryMode: configuration.admob.deliveryMode,
        iosUnitId: configuration.admob.iosInterstitialId,
        androidUnitId: configuration.admob.androidInterstitialId,
        frequency: SharedPreferencesAdvertisingFrequency(),
        subscriptions: subscriptions,
        initializeSdk: adsBootstrap.initialize,
        logger: logger,
      ),
    );
  }

  final SenfyDatabase? database;
  final LedgerRepository ledger;
  final BackupRepository backups;
  final SubscriptionRepository subscriptions;
  final SubscriptionUi subscriptionUi;
  final PremiumPreviewController? premiumPreview;
  final ReviewAccessController? reviewAccess;
  final LaunchPreferences launchPreferences;
  final CompanionRepository companion;
  final CompanionBackupRepository companionBackups;
  final DateTime Function() now;
  final FeatureDiscoveryPreferences discoveryPreferences;
  final AppLogger logger;
  final InterstitialAdvertising advertising;
  final SettingsInformation settingsInformation;
  final NativeAppAppearance nativeAppearance;
  final SupportRepository support;

  PremiumAccessPolicy get access =>
      PremiumAccessPolicy(() => subscriptions.status);

  ConvertCurrency get convertCurrency => ConvertCurrency(ledger, backups);

  RestoreBackup get restoreBackup => RestoreBackup(ledger, backups);

  Future<void> close() async {
    await companion.close();
    await advertising.close();
    await subscriptions.close();
    await database?.close();
  }
}
