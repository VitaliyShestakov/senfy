import FirebaseAppCheck
import FirebaseCore
import Flutter
import PurchasesHybridCommon
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private var preferredAppearance: UIUserInterfaceStyle = .unspecified

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)

    let paywallLifecycle = FlutterEventChannel(
      name: "senfy/paywall_lifecycle",
      binaryMessenger: engineBridge.applicationRegistrar.messenger()
    )
    paywallLifecycle.setStreamHandler(PaywallLifecycleStreamHandler())

    let channel = FlutterMethodChannel(
      name: "senfy/firebase_app_check",
      binaryMessenger: engineBridge.applicationRegistrar.messenger()
    )
    channel.setMethodCallHandler { call, result in
      guard call.method == "disable" else {
        result(FlutterMethodNotImplemented)
        return
      }
      // Dart calls this before Firebase.initializeApp when App Check is off.
      // No provider means no automatic DeviceCheck/App Attest requests.
      AppCheck.setAppCheckProviderFactory(DisabledAppCheckProviderFactory())
      result(nil)
    }

    let appearanceChannel = FlutterMethodChannel(
      name: "senfy/appearance",
      binaryMessenger: engineBridge.applicationRegistrar.messenger()
    )
    appearanceChannel.setMethodCallHandler { [weak self] call, result in
      guard call.method == "setTheme" else {
        result(FlutterMethodNotImplemented)
        return
      }
      guard let code = call.arguments as? String,
            let theme = NativeAppTheme(rawValue: code),
            let self else {
        result(FlutterError(code: "invalid_theme", message: "Invalid app theme", details: nil))
        return
      }

      self.preferredAppearance = theme.interfaceStyle
      self.synchronizeNativeAppearance()
      result(nil)
    }
  }

  private func synchronizeNativeAppearance() {
    window?.overrideUserInterfaceStyle = preferredAppearance
    for scene in UIApplication.shared.connectedScenes {
      guard let windowScene = scene as? UIWindowScene else {
        continue
      }
      for window in windowScene.windows {
        window.overrideUserInterfaceStyle = preferredAppearance
      }
    }
  }
}

private final class PaywallLifecycleStreamHandler: NSObject, FlutterStreamHandler {
  private var generation = 0
  private var observing = false

  func onListen(
    withArguments arguments: Any?,
    eventSink events: @escaping FlutterEventSink
  ) -> FlutterError? {
    guard let offeringId = arguments as? String else {
      return FlutterError(code: "invalid_offering", message: "Invalid offering", details: nil)
    }

    generation += 1
    let currentGeneration = generation
    let startedAt = Int64(Date().timeIntervalSince1970 * 1000)
    var notified = false
    observing = true
    // RevenueCat's hybrid layer dispatches this callback on the main queue.
    CommonFunctionality.setTrackedEventListener { [weak self] event in
      guard let self,
            self.generation == currentGeneration,
            !notified,
            event["type"] as? String == "paywall_impression",
            event["offering_id"] as? String == offeringId,
            let timestamp = event["timestamp"] as? NSNumber,
            timestamp.int64Value >= startedAt else {
        return
      }

      notified = true
      events(true)
    }
    // Acknowledge observer registration before Flutter creates the SDK view.
    events(false)
    return nil
  }

  func onCancel(withArguments arguments: Any?) -> FlutterError? {
    generation += 1
    if observing {
      observing = false
      CommonFunctionality.setTrackedEventListener { _ in }
    }
    return nil
  }
}

private enum NativeAppTheme: String {
  case system
  case light
  case dark

  var interfaceStyle: UIUserInterfaceStyle {
    switch self {
    case .system: return .unspecified
    case .light: return .light
    case .dark: return .dark
    }
  }
}

private final class DisabledAppCheckProviderFactory: NSObject, AppCheckProviderFactory {
  func createProvider(with app: FirebaseApp) -> (any AppCheckProvider)? {
    return nil
  }
}
