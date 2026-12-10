import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'carbon_accessibility_plugin_pigeon.dart';

abstract class CarbonAccessibilityPluginPlatform extends PlatformInterface {
  /// Constructs a CarbonAccessibilityPluginPlatform.
  CarbonAccessibilityPluginPlatform() : super(token: _token);

  static final Object _token = Object();

  static CarbonAccessibilityPluginPlatform _instance =
      PigeonCarbonAccessibilityPlugin();

  /// The instance of [CarbonAccessibilityPluginPlatform] to use.
  ///
  /// Defaults to [PigeonCarbonAccessibilityPlugin].
  static CarbonAccessibilityPluginPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [CarbonAccessibilityPluginPlatform] when
  /// they register themselves.
  static set instance(CarbonAccessibilityPluginPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<bool> isHighContrastEnabled();
}
