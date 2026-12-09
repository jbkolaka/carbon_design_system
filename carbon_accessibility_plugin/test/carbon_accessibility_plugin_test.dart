import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:carbon_accessibility_plugin/carbon_accessibility_plugin.dart';
import 'package:carbon_accessibility_plugin/carbon_accessibility_plugin_pigeon.dart';
import 'package:carbon_accessibility_plugin/carbon_accessibility_plugin_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockCarbonAccessibilityPluginPlatform
    with MockPlatformInterfaceMixin
    implements CarbonAccessibilityPluginPlatform {
  @override
  Future<bool> isHighContrastEnabled() => Future.value(true);
}

void main() {
  final initialPlatform = CarbonAccessibilityPluginPlatform.instance;

  tearDown(() {
    CarbonAccessibilityPluginPlatform.instance = initialPlatform;
  });

  test('PigeonCarbonAccessibilityPlugin is the default instance', () {
    expect(initialPlatform, isInstanceOf<PigeonCarbonAccessibilityPlugin>());
  });

  testWidgets('reads native high contrast on Android', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    try {
      final fakePlatform = MockCarbonAccessibilityPluginPlatform();
      CarbonAccessibilityPluginPlatform.instance = fakePlatform;
      late Future<bool> result;

      await tester.pumpWidget(
        Builder(
          builder: (context) {
            result = CarbonAccessibilityPlugin.isHighContrastEnabled(context);
            return const SizedBox.shrink();
          },
        ),
      );

      expect(await result, isTrue);
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }
  });

  testWidgets('uses Flutter high-contrast setting on non-Android platforms', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    try {
      late Future<bool> result;

      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(highContrast: true),
          child: Builder(
            builder: (context) {
              result = CarbonAccessibilityPlugin.isHighContrastEnabled(context);
              return const SizedBox.shrink();
            },
          ),
        ),
      );

      expect(await result, isTrue);
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }
  });
}
