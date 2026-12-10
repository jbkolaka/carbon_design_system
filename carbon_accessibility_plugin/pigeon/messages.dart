import 'package:pigeon/pigeon.dart';

// This file is where you define the interface between Dart code and host
// platform code. After editing this file, run
//   dart run pigeon --input pigeon/messages.dart
// to re-generate all of the output files.
//
// If you add new platforms to your plugin, add the corresponding output
// options in the PigeonOptions below.
//
// To learn more about Pigeon, see https://pub.dev/packages/pigeon.

@ConfigurePigeon(
  PigeonOptions(
    dartPackageName: 'carbon_accessibility_plugin',
    dartOut: 'lib/src/messages.g.dart',
    kotlinOut:
        'android/src/main/kotlin/com/ibm/carbon_accessibility_plugin/Messages.g.kt',
    kotlinOptions: KotlinOptions(package: 'com.ibm.carbon_accessibility_plugin'),
    swiftOut: [
      'ios/carbon_accessibility_plugin/Sources/carbon_accessibility_plugin/Messages.g.swift',
    ],
  ),
)
@HostApi()
abstract class CarbonAccessibilityPluginApi {
  /// Returns whether the system high-contrast setting is enabled.
  bool isHighContrastEnabled();
}
