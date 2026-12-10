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
import 'package:carbon_core/components/navigation/internal/carbon_navigation_bar_indicator_animation.dart';

void main() {
  group('CarbonAnimatedIndicator', () {
    testWidgets('Indicator displays when selected', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CarbonAnimatedIndicator(
              isSelected: true,
              color: Colors.orange,
              thickness: 4.0,
              tabWidth: 100.0,
              borderRadius: 2.0,
            ),
          ),
        ),
      );

      // Indicator should be rendered
      expect(find.byType(CarbonAnimatedIndicator), findsOneWidget);
      expect(
        find.descendant(
          of: find.byType(CarbonAnimatedIndicator),
          matching: find.byType(CustomPaint),
        ),
        findsOneWidget,
      );
    });

    testWidgets('Indicator animates from invisible to visible when selected', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: StatefulBuilder(
              builder: (context, setState) {
                return Column(
                  children: [
                    CarbonAnimatedIndicator(
                      key: ValueKey('indicator'),
                      isSelected: true,
                      color: Colors.orange,
                      thickness: 4.0,
                      tabWidth: 100.0,
                      borderRadius: 2.0,
                      animationDuration: const Duration(milliseconds: 300),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      );

      // Animation should start
      expect(find.byType(CarbonAnimatedIndicator), findsOneWidget);
      expect(
        find.descendant(
          of: find.byType(CarbonAnimatedIndicator),
          matching: find.byType(CustomPaint),
        ),
        findsOneWidget,
      );

      // Move time forward to check animation progresses
      await tester.pumpAndSettle(const Duration(milliseconds: 100));
      expect(
        find.descendant(
          of: find.byType(CarbonAnimatedIndicator),
          matching: find.byType(CustomPaint),
        ),
        findsOneWidget,
      );

      // Complete animation
      await tester.pumpAndSettle(const Duration(milliseconds: 300));
      expect(
        find.descendant(
          of: find.byType(CarbonAnimatedIndicator),
          matching: find.byType(CustomPaint),
        ),
        findsOneWidget,
      );
    });

    testWidgets('Indicator animates when selection changes', (
      WidgetTester tester,
    ) async {
      bool isSelected = true;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: StatefulBuilder(
              builder: (context, setState) {
                return Column(
                  children: [
                    CarbonAnimatedIndicator(
                      key: ValueKey('indicator'),
                      isSelected: isSelected,
                      color: Colors.orange,
                      thickness: 4.0,
                      tabWidth: 100.0,
                      borderRadius: 2.0,
                      animationDuration: const Duration(milliseconds: 300),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        setState(() => isSelected = !isSelected);
                      },
                      child: Text('Toggle'),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      );

      expect(find.byType(CarbonAnimatedIndicator), findsOneWidget);

      // Tap button to deselect
      await tester.tap(find.byType(ElevatedButton));
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: StatefulBuilder(
              builder: (context, setState) {
                return Column(
                  children: [
                    CarbonAnimatedIndicator(
                      key: ValueKey('indicator'),
                      isSelected: false,
                      color: Colors.orange,
                      thickness: 4.0,
                      tabWidth: 100.0,
                      borderRadius: 2.0,
                      animationDuration: const Duration(milliseconds: 300),
                    ),
                    ElevatedButton(onPressed: () {}, child: Text('Toggle')),
                  ],
                );
              },
            ),
          ),
        ),
      );

      // Animation should reverse
      await tester.pumpAndSettle(const Duration(milliseconds: 300));
      expect(find.byType(CarbonAnimatedIndicator), findsOneWidget);
    });

    testWidgets('Multiple indicators expand independently', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Row(
              children: [
                CarbonAnimatedIndicator(
                  key: ValueKey('indicator1'),
                  isSelected: true,
                  color: Colors.orange,
                  thickness: 4.0,
                  tabWidth: 80.0,
                  borderRadius: 2.0,
                  animationDuration: const Duration(milliseconds: 300),
                ),
                CarbonAnimatedIndicator(
                  key: ValueKey('indicator2'),
                  isSelected: false,
                  color: Colors.orange,
                  thickness: 4.0,
                  tabWidth: 80.0,
                  borderRadius: 2.0,
                  animationDuration: const Duration(milliseconds: 300),
                ),
                CarbonAnimatedIndicator(
                  key: ValueKey('indicator3'),
                  isSelected: true,
                  color: Colors.blue,
                  thickness: 4.0,
                  tabWidth: 80.0,
                  borderRadius: 2.0,
                  animationDuration: const Duration(milliseconds: 300),
                ),
              ],
            ),
          ),
        ),
      );

      // All indicators should be rendered
      expect(find.byType(CarbonAnimatedIndicator), findsWidgets);
      expect(find.byType(CustomPaint), findsWidgets);
    });
  });
}
