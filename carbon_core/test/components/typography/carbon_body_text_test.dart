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
import 'package:carbon_core/components/typography/carbon_body_text.dart';

import '../../helpers/testable_widget_helper.dart';

void main() {
  group('CarbonBodyText common behavior', () {
    testWidgets('preserves builder color when rendering bold text', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          CarbonBodyText(
            text: 'This is **bold** text',
            colorBuilder: (_) => Colors.green,
          ),
        ),
      );

      final text = tester.widget<Text>(find.byType(Text));
      final root = text.textSpan! as TextSpan;
      final wrapper = root.children!.single as TextSpan;
      final bold = wrapper.children!.whereType<TextSpan>().singleWhere(
        (span) => span.text == 'bold',
      );
      expect(root.toPlainText(), 'This is bold text');
      expect(root.style?.color, Colors.green);
      expect(bold.style?.color, Colors.green);
      expect(bold.style?.fontWeight, FontWeight.bold);
    });

    testWidgets('renders the provided text', (tester) async {
      await tester.pumpWidget(
        testableWidget(const CarbonBodyText(text: 'Hello world')),
      );

      expect(find.text('Hello world'), findsOneWidget);
    });

    testWidgets('applies the color override when provided', (tester) async {
      await tester.pumpWidget(
        testableWidget(
          CarbonBodyText(text: 'Colored text', colorBuilder: (_) => Colors.red),
        ),
      );

      final textWidget = tester.widget<Text>(find.text('Colored text'));
      expect(textWidget.textSpan?.style?.color, Colors.red);
    });

    testWidgets('renders bold markdown syntax', (tester) async {
      await tester.pumpWidget(
        testableWidget(const CarbonBodyText(text: 'This is **bold** text')),
      );

      final textWidget = tester.widget<Text>(find.byType(Text));
      final wrapper =
          (textWidget.textSpan! as TextSpan).children!.single as TextSpan;
      final boldSpan =
          wrapper.children!.firstWhere(
                (span) => (span as TextSpan).text == 'bold',
              )
              as TextSpan;
      expect(boldSpan.style?.fontWeight, FontWeight.bold);
    });
  });

  group('CarbonBodyText', () {
    testWidgets('defaults to CarbonBodySize.medium and defaultWeight', (
      tester,
    ) async {
      const widget = CarbonBodyText(text: 'Body');
      expect(widget.size, CarbonBodyTextSize.medium);
      expect(widget.weight, CarbonTextWeight.defaultWeight);
    });

    testWidgets('renders every size and weight without error', (tester) async {
      for (final weight in CarbonTextWeight.values) {
        for (final size in CarbonBodyTextSize.values) {
          await tester.pumpWidget(
            testableWidget(
              CarbonBodyText(
                text: 'Body $weight $size',
                size: size,
                weight: weight,
              ),
            ),
          );
          expect(find.text('Body $weight $size'), findsOneWidget);
        }
      }
    });

    testWidgets('.rich colors only the span wrapped in withColor', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          CarbonBodyText.rich(
            text: buildCarbonAnnotatedText((builder) {
              builder.append('Plain ');
              builder.withColor(
                (context) => Colors.red,
                () => builder.append('Colored'),
              );
            }),
          ),
        ),
      );

      final textWidget = tester.widget<Text>(find.byType(Text));
      final spans = (textWidget.textSpan! as TextSpan).children!;
      expect((spans[0] as TextSpan).style?.color, isNot(Colors.red));
      expect((spans[1] as TextSpan).style?.color, Colors.red);
    });
  });
}
