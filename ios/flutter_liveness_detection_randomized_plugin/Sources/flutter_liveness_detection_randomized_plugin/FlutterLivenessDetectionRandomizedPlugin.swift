import Flutter
import UIKit

public class FlutterLivenessDetectionRandomizedPlugin: NSObject, FlutterPlugin {
  public static func register(with registrar: FlutterPluginRegistrar) {
    warnIfFaceDetectorModelIsMissing()
    let channel = FlutterMethodChannel(name: "flutter_liveness_detection_randomized_plugin", binaryMessenger: registrar.messenger())
    let instance = FlutterLivenessDetectionRandomizedPlugin()
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "getPlatformVersion":
      result("iOS " + UIDevice.current.systemVersion)
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  /// ML Kit's face detection model is not copied into the app automatically when ML Kit is
  /// installed through Swift Package Manager. Log a clear message instead of failing silently.
  private static func warnIfFaceDetectorModelIsMissing() {
    if Bundle.main.path(forResource: "GoogleMVFaceDetectorResources", ofType: "bundle") == nil {
      NSLog("[flutter_liveness_detection_randomized_plugin] GoogleMVFaceDetectorResources.bundle was not found in the app bundle. Face detection will not work until it is added to the Runner target under Build Phases > Copy Bundle Resources. See the plugin README (Platform Setup > iOS).")
    }
  }
}
