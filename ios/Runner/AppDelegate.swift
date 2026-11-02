import FirebaseAppCheck
import FirebaseCore
import Flutter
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
