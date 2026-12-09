//
// Software Name: Carbon Design System Flutter
// SPDX-FileCopyrightText: Copyright (c) IBM Corp.
// SPDX-License-Identifier: Apache-2.0
//
// This software is distributed under the Apache-2.0 license,
// the text of which is available at https://www.apache.org/licenses/LICENSE-2.0
// or see the "LICENSE" file for more details.
//
// Software description: Flutter library of reusable graphical components
//

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:carbon_core/components/skeleton/carbon_skeleton.dart';

import '../../helpers/testable_widget_helper.dart';

void main() {
  group('CarbonSkeleton', () {
    testWidgets('fills the available space when width/height are omitted', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          const SizedBox(width: 200, height: 80, child: CarbonSkeleton()),
        ),
      );

      final size = tester.getSize(find.byType(CarbonSkeleton));
      expect(size.width, 200);
      expect(size.height, 80);
    });

    testWidgets('animates with a shimmer sweep by default', (tester) async {
      await tester.pumpWidget(
        testableWidget(
          const SizedBox(width: 200, height: 80, child: CarbonSkeleton()),
        ),
      );

      final shimmerFinder = find.descendant(
        of: find.byType(CarbonSkeleton),
        matching: find.byType(Transform),
      );
      expect(shimmerFinder, findsOneWidget);

      // Pumping the animation should not throw and should keep the shimmer layer mounted.
      await tester.pump(const Duration(milliseconds: 200));
      expect(shimmerFinder, findsOneWidget);
    });

    testWidgets('renders a static placeholder when animated is false', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          const SizedBox(
            width: 200,
            height: 80,
            child: CarbonSkeleton(animated: false),
          ),
        ),
      );

      expect(
        find.descendant(
          of: find.byType(CarbonSkeleton),
          matching: find.byType(Transform),
        ),
        findsNothing,
      );
    });

    testWidgets(
      'renders a static placeholder when the system requests reduced motion',
      (tester) async {
        await tester.pumpWidget(
          testableWidget(
            MediaQuery(
              data: const MediaQueryData(disableAnimations: true),
              child: const SizedBox(
                width: 120,
                height: 24,
                child: CarbonSkeleton(),
              ),
            ),
          ),
        );

        expect(
          find.descendant(
            of: find.byType(CarbonSkeleton),
            matching: find.byType(Transform),
          ),
          findsNothing,
        );
      },
    );

    testWidgets('is excluded from semantics as a single loading node', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          const SizedBox(width: 120, height: 24, child: CarbonSkeleton()),
        ),
      );

      expect(find.byType(Semantics), findsWidgets);
      expect(
        find.descendant(
          of: find.byType(CarbonSkeleton),
          matching: find.byType(ExcludeSemantics),
        ),
        findsOneWidget,
      );
    });

    testWidgets('disposes its animation controller without error', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          const SizedBox(width: 120, height: 24, child: CarbonSkeleton()),
        ),
      );

      await tester.pumpWidget(testableWidget(const SizedBox.shrink()));

      expect(tester.takeException(), isNull);
    });
  });
}
