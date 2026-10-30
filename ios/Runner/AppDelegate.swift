import FirebaseAppCheck
import FirebaseCore
import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)

    let channel = FlutterMethodChannel(
      name: "cashify/firebase_app_check",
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
  }
}

private final class DisabledAppCheckProviderFactory: NSObject, AppCheckProviderFactory {
  func createProvider(with app: FirebaseApp) -> (any AppCheckProvider)? {
    return nil
  }
}
