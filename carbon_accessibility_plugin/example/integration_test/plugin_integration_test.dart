// This is a basic Flutter integration test.
//
// Since integration tests run in a full Flutter application, they can interact
// with the host side of a plugin implementation, unlike Dart unit tests.
//
// For more information about Flutter integration tests, please see
// https://flutter.dev/to/integration-testing

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'package:carbon_accessibility_plugin/carbon_accessibility_plugin.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('reads the host high-contrast setting', (
    WidgetTester tester,
  ) async {
    late Future<bool> highContrast;

    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) {
            highContrast = CarbonAccessibilityPlugin.isHighContrastEnabled(
              context,
            );
            return const SizedBox.shrink();
          },
        ),
      ),
    );

    expect(await highContrast, isA<bool>());
  });
}
