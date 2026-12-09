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
import 'package:carbon_core/components/typography/carbon_annotated_text.dart';
import 'package:carbon_core/components/typography/carbon_display_text.dart';

import '../../helpers/testable_widget_helper.dart';

void main() {
  group('CarbonDisplayText common behavior', () {
    testWidgets('renders the provided text', (tester) async {
      await tester.pumpWidget(
        testableWidget(const CarbonDisplayText(text: 'Hello world')),
      );

      expect(find.text('Hello world'), findsOneWidget);
    });
  });

  group('CarbonDisplayText', () {
    testWidgets('defaults to CarbonDisplaySize.large', (tester) async {
      const widget = CarbonDisplayText(text: 'Display');
      expect(widget.size, CarbonDisplayTextSize.large);

      await tester.pumpWidget(testableWidget(widget));
      expect(find.text('Display'), findsOneWidget);
    });

    testWidgets('renders every size without error', (tester) async {
      for (final size in CarbonDisplayTextSize.values) {
        await tester.pumpWidget(
          testableWidget(CarbonDisplayText(text: 'Display $size', size: size)),
        );
        expect(find.text('Display $size'), findsOneWidget);
      }
    });

    testWidgets('.rich colors only the span wrapped in withColor', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          CarbonDisplayText.rich(
            text: buildCarbonAnnotatedText((builder) {
              builder.append('Plain ');
              builder.withColor((context) => Colors.red, () => builder.append('Colored'));
            }),
          ),
        ),
      );

      final textWidget = tester.widget<Text>(find.byType(Text));
      final spans = (textWidget.textSpan! as TextSpan).children!;
      expect((spans[0] as TextSpan).toPlainText(), 'Plain ');
      expect((spans[0] as TextSpan).style?.color, isNot(Colors.red));
      expect((spans[1] as TextSpan).toPlainText(), 'Colored');
      expect((spans[1] as TextSpan).style?.color, Colors.red);
    });
  });
}
