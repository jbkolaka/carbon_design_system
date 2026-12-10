import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:carbon_accessibility_plugin/carbon_accessibility_plugin_pigeon.dart';
import 'package:carbon_accessibility_plugin/src/messages.g.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('isHighContrastEnabled', () async {
    final api = FakeCarbonAccessibilityPluginApi(highContrastEnabled: true);
    final plugin = PigeonCarbonAccessibilityPlugin(api: api);

    expect(await plugin.isHighContrastEnabled(), isTrue);
  });
}

/// Fake implementation of the Pigeon API that provides a pre-set response.
class FakeCarbonAccessibilityPluginApi implements CarbonAccessibilityPluginApi {
  FakeCarbonAccessibilityPluginApi({required this.highContrastEnabled});

  final bool highContrastEnabled;

  @override
  Future<bool> isHighContrastEnabled() async {
    return highContrastEnabled;
  }

  @override
  // ignore: non_constant_identifier_names
  BinaryMessenger? get pigeonVar_binaryMessenger => null;

  @override
  // ignore: non_constant_identifier_names
  String get pigeonVar_messageChannelSuffix => '';
}
