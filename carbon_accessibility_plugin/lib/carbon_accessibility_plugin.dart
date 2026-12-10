import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import 'carbon_accessibility_plugin_platform_interface.dart';

class CarbonAccessibilityPlugin {
  /// Reads native high-contrast settings on Android and Flutter accessibility
  /// settings on other platforms.
  static Future<bool> isHighContrastEnabled(BuildContext context) async {
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      return CarbonAccessibilityPluginPlatform.instance.isHighContrastEnabled();
    }
    return MediaQuery.highContrastOf(context);
  }
}
