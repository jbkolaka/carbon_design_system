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
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:carbon_core/components/typography/carbon_annotated_text.dart';
import 'package:carbon_core/components/typography/carbon_heading_text.dart';

import '../../helpers/testable_widget_helper.dart';

void main() {
  group('CarbonHeadingText common behavior', () {
    testWidgets('renders the provided text', (tester) async {
      await tester.pumpWidget(
        testableWidget(const CarbonHeadingText(text: 'Hello world')),
      );

      expect(find.text('Hello world'), findsOneWidget);
    });
  });

  group('CarbonHeadingText', () {
    testWidgets('defaults to CarbonHeadingSize.large', (tester) async {
      const widget = CarbonHeadingText(text: 'Heading');
      expect(widget.size, CarbonHeadingTextSize.large);
    });

    testWidgets('renders every size without error', (tester) async {
      for (final size in CarbonHeadingTextSize.values) {
        await tester.pumpWidget(
          testableWidget(CarbonHeadingText(text: 'Heading $size', size: size)),
        );
        expect(find.text('Heading $size'), findsOneWidget);
      }
    });
  });

  group('CarbonHeadingText marker', () {
    testWidgets('is shown by default for CarbonHeadingSize.large', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(const CarbonHeadingText(text: 'Heading')),
      );

      expect(find.byType(SvgPicture), findsOneWidget);
    });

    testWidgets('is not shown for sizes other than large', (tester) async {
      for (final size in CarbonHeadingTextSize.values.where(
        (s) => s != CarbonHeadingTextSize.large,
      )) {
        await tester.pumpWidget(
          testableWidget(CarbonHeadingText(text: 'Heading $size', size: size)),
        );
        expect(find.byType(SvgPicture), findsNothing);
      }
    });

    testWidgets('is not shown when marker is set to false', (tester) async {
      await tester.pumpWidget(
        testableWidget(const CarbonHeadingText(text: 'Heading', marker: false)),
      );

      expect(find.byType(SvgPicture), findsNothing);
    });

    testWidgets('is still shown together with .rich colored text', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          CarbonHeadingText.rich(
            text: buildCarbonAnnotatedText((builder) {
              builder.append('Plain ');
              builder.withColor((context) => Colors.red, () => builder.append('Colored'));
            }),
          ),
        ),
      );

      // The marker follows its own rules, independent of the text content.
      expect(find.byType(SvgPicture), findsOneWidget);
    });
  });

  group('CarbonHeadingText.rich', () {
    testWidgets('renders every appended span', (tester) async {
      await tester.pumpWidget(
        testableWidget(
          CarbonHeadingText.rich(
            text: buildCarbonAnnotatedText((builder) {
              builder.append('This is ');
              builder.withColor(
                (context) => Colors.red,
                () => builder.append('brand primary text'),
              );
            }),
          ),
        ),
      );

      final textWidget = tester.widget<Text>(find.byType(Text));
      final spans = (textWidget.textSpan! as TextSpan).children!;
      expect(spans, hasLength(2));
      expect((spans[0] as TextSpan).toPlainText(), 'This is ');
      expect((spans[1] as TextSpan).toPlainText(), 'brand primary text');
    });

    testWidgets('colors only the span wrapped in withColor', (tester) async {
      await tester.pumpWidget(
        testableWidget(
          CarbonHeadingText.rich(
            text: buildCarbonAnnotatedText((builder) {
              builder.append('Plain ');
              builder.withColor((context) => Colors.red, () => builder.append('Colored'));
            }),
          ),
        ),
      );

      final textWidget = tester.widget<Text>(find.byType(Text));
      final spans = (textWidget.textSpan! as TextSpan).children!;
      expect((spans[0] as TextSpan).style?.color, isNot(Colors.red));
      expect((spans[1] as TextSpan).style?.color, Colors.red);
    });

    testWidgets('restores the previous color after withColor returns', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          CarbonHeadingText.rich(
            text: buildCarbonAnnotatedText((builder) {
              builder.withColor((context) => Colors.red, () => builder.append('Red'));
              builder.append('Default again');
            }),
          ),
        ),
      );

      final textWidget = tester.widget<Text>(find.byType(Text));
      final spans = (textWidget.textSpan! as TextSpan).children!;
      expect((spans[0] as TextSpan).style?.color, Colors.red);
      expect((spans[1] as TextSpan).style?.color, isNot(Colors.red));
    });

    testWidgets('also supports bold markdown syntax within a colored span', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          CarbonHeadingText.rich(
            text: buildCarbonAnnotatedText((builder) {
              builder.withColor(
                (context) => Colors.red,
                () => builder.append('**Bold and red**'),
              );
            }),
          ),
        ),
      );

      final textWidget = tester.widget<Text>(find.byType(Text));
      final outerSpans = (textWidget.textSpan! as TextSpan).children!;
      final innerSpans = (outerSpans[0] as TextSpan).children!;
      final boldSpan = innerSpans.first as TextSpan;
      expect(boldSpan.text, 'Bold and red');
      expect(boldSpan.style?.fontWeight, FontWeight.bold);
      expect(boldSpan.style?.color, Colors.red);
    });
  });
}
