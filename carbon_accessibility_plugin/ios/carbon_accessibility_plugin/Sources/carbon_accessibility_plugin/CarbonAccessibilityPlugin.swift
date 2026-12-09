import Flutter
import UIKit

public class CarbonAccessibilityPlugin: NSObject, FlutterPlugin, CarbonAccessibilityPluginApi {
  public static func register(with registrar: FlutterPluginRegistrar) {
    let instance = CarbonAccessibilityPlugin()
    CarbonAccessibilityPluginApiSetup.setUp(binaryMessenger: registrar.messenger(), api: instance)
  }

  public func isHighContrastEnabled() throws -> Bool {
    return UIAccessibility.isDarkerSystemColorsEnabled
  }
}
