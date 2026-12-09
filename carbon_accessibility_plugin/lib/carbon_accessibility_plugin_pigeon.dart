import 'package:flutter/foundation.dart';

import 'carbon_accessibility_plugin_platform_interface.dart';
import 'src/messages.g.dart';

/// An implementation of [CarbonAccessibilityPluginPlatform] that uses Pigeon, for
/// non-web platforms.
class PigeonCarbonAccessibilityPlugin
    extends CarbonAccessibilityPluginPlatform {
  /// Creates a new plugin implementation instance.
  PigeonCarbonAccessibilityPlugin({
    @visibleForTesting CarbonAccessibilityPluginApi? api,
  }) : _hostApi = api ?? CarbonAccessibilityPluginApi();

  final CarbonAccessibilityPluginApi _hostApi;

  @override
  Future<bool> isHighContrastEnabled() async {
    return _hostApi.isHighContrastEnabled();
  }
}
