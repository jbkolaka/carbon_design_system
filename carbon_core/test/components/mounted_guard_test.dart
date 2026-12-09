/*
 * // Software Name: Carbon Design System Flutter
 * // SPDX-FileCopyrightText: Copyright (c) IBM Corp.
 * // SPDX-License-Identifier: Apache-2.0
 * //
 * // This software is distributed under the Apache-2.0 license,
 * // the text of which is available at https://www.apache.org/licenses/LICENSE-2.0
 * // or see the "LICENSE" file for more details.
 * //
 * // Software description: Flutter library of reusable graphical components
 * //
 */

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:carbon_core/components/checkbox/carbon_checkbox.dart'
    show CarbonCheckbox;
import 'package:carbon_core/components/chip/carbon_filter_chip.dart'
    show CarbonFilterChip;
import 'package:carbon_core/components/chip/carbon_suggestion_chip.dart'
    show CarbonSuggestionChip;
import 'package:carbon_core/components/radio_button/carbon_radio_button.dart'
    show CarbonRadioButton;
import 'package:carbon_core/components/switch/carbon_switch.dart' show CarbonSwitch;

/// Wraps a widget with the minimum setup required for widget tests.
Widget _testableWidget(Widget child) {
  return MaterialApp(home: Scaffold(body: child));
}

/// Regression tests for the "Null check operator used on a null value" crash.
///
/// The bug occurred when a component with an async `didChangeDependencies`
/// callback (calling `CarbonAccessibilityPlugin.isHighContrastEnabled`) was
/// disposed before the Future completed, causing `setState` on an unmounted
/// State. The fix adds a `if (mounted)` guard before `setState`.
///
/// These tests verify that quickly removing each component from the tree
/// does NOT throw "Null check operator used on a null value".
void main() {
  group('Mounted guard - no setState after dispose', () {
    testWidgets('CarbonRadioButton does not crash when disposed quickly', (
      tester,
    ) async {
      // Track if "Null check operator" error occurs (the crash we fixed).
      String? nullCheckError;
      final originalOnError = FlutterError.onError;
      FlutterError.onError = (details) {
        if (details.exceptionAsString().contains('Null check operator')) {
          nullCheckError = details.exceptionAsString();
        }
      };

      await tester.pumpWidget(
        _testableWidget(
          CarbonRadioButton<int>(value: 1, groupValue: 1, onChanged: (_) {}),
        ),
      );

      await tester.pumpWidget(_testableWidget(const SizedBox.shrink()));
      await tester.pump(const Duration(seconds: 1));

      FlutterError.onError = originalOnError;
      expect(
        nullCheckError,
        isNull,
        reason: 'setState was called after dispose',
      );
    });

    testWidgets('CarbonCheckbox does not crash when disposed quickly', (
      tester,
    ) async {
      String? nullCheckError;
      final originalOnError = FlutterError.onError;
      FlutterError.onError = (details) {
        if (details.exceptionAsString().contains('Null check operator')) {
          nullCheckError = details.exceptionAsString();
        }
      };

      await tester.pumpWidget(
        _testableWidget(CarbonCheckbox(value: true, onChanged: (_) {})),
      );

      await tester.pumpWidget(_testableWidget(const SizedBox.shrink()));
      await tester.pump(const Duration(seconds: 1));

      FlutterError.onError = originalOnError;
      expect(
        nullCheckError,
        isNull,
        reason: 'setState was called after dispose',
      );
    });

    testWidgets('CarbonSwitch does not crash when disposed quickly', (
      tester,
    ) async {
      String? nullCheckError;
      final originalOnError = FlutterError.onError;
      FlutterError.onError = (details) {
        if (details.exceptionAsString().contains('Null check operator')) {
          nullCheckError = details.exceptionAsString();
        }
      };

      await tester.pumpWidget(
        _testableWidget(CarbonSwitch(value: true, onChanged: (_) {})),
      );

      await tester.pumpWidget(_testableWidget(const SizedBox.shrink()));
      await tester.pump(const Duration(seconds: 1));

      FlutterError.onError = originalOnError;
      expect(
        nullCheckError,
        isNull,
        reason: 'setState was called after dispose',
      );
    });

    testWidgets('CarbonSuggestionChip does not crash when disposed quickly', (
      tester,
    ) async {
      String? nullCheckError;
      final originalOnError = FlutterError.onError;
      FlutterError.onError = (details) {
        if (details.exceptionAsString().contains('Null check operator')) {
          nullCheckError = details.exceptionAsString();
        }
      };

      await tester.pumpWidget(
        _testableWidget(CarbonSuggestionChip(label: 'Test', onPressed: () {})),
      );

      await tester.pumpWidget(_testableWidget(const SizedBox.shrink()));
      await tester.pump(const Duration(seconds: 1));

      FlutterError.onError = originalOnError;
      expect(
        nullCheckError,
        isNull,
        reason: 'setState was called after dispose',
      );
    });

    testWidgets('CarbonFilterChip does not crash when disposed quickly', (
      tester,
    ) async {
      String? nullCheckError;
      final originalOnError = FlutterError.onError;
      FlutterError.onError = (details) {
        if (details.exceptionAsString().contains('Null check operator')) {
          nullCheckError = details.exceptionAsString();
        }
      };

      await tester.pumpWidget(
        _testableWidget(CarbonFilterChip(label: 'Test', onSelected: (_) {})),
      );

      await tester.pumpWidget(_testableWidget(const SizedBox.shrink()));
      await tester.pump(const Duration(seconds: 1));

      FlutterError.onError = originalOnError;
      expect(
        nullCheckError,
        isNull,
        reason: 'setState was called after dispose',
      );
    });
  });
}
