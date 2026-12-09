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
import 'package:carbon_core/components/skeleton/internal/carbon_skeleton_layout.dart';
import 'package:carbon_core/components/skeleton/carbon_skeleton.dart';

import '../../../helpers/testable_widget_helper.dart';

void main() {
  group('CarbonSkeletonLayout', () {
    testWidgets('renders the content directly when not visible', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          CarbonSkeletonLayout(
            visible: false,
            content: (context) => const Text('content'),
          ),
        ),
      );

      expect(find.text('content'), findsOneWidget);
      expect(find.byType(CarbonSkeleton), findsNothing);
    });

    testWidgets('overlays a skeleton matching the content size when visible', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          CarbonSkeletonLayout(
            visible: true,
            content: (context) =>
                const SizedBox(width: 150, height: 40, child: Text('x')),
          ),
        ),
      );

      expect(find.byType(CarbonSkeleton), findsOneWidget);
      final size = tester.getSize(find.byType(CarbonSkeletonLayout));
      expect(size.width, 150);
      expect(size.height, 40);
    });

    testWidgets('hides the content from semantics and touch when visible', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          CarbonSkeletonLayout(
            visible: true,
            content: (context) => const SizedBox(
              width: 100,
              height: 30,
              child: Text('hidden content'),
            ),
          ),
        ),
      );

      expect(
        find.descendant(
          of: find.byType(CarbonSkeletonLayout),
          matching: find.byType(IgnorePointer),
        ),
        findsWidgets,
      );
      expect(
        find.descendant(
          of: find.byType(CarbonSkeletonLayout),
          matching: find.byType(ExcludeSemantics),
        ),
        findsWidgets,
      );
    });
  });
}
