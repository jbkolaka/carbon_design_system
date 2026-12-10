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
import 'package:carbon_core/components/typography/carbon_code_text.dart';
import 'package:carbon_theme_contract/theme/scheme/typography/carbon_system_monospace_font.dart';

import '../../helpers/testable_widget_helper.dart';

void main() {
  group('CarbonCodeText common behavior', () {
    testWidgets('renders the provided text', (tester) async {
      await tester.pumpWidget(
        testableWidget(const CarbonCodeText(text: 'const x = 1;')),
      );

      expect(find.text('const x = 1;'), findsOneWidget);
    });

    testWidgets('applies the color override when provided', (tester) async {
      await tester.pumpWidget(
        testableWidget(
          CarbonCodeText(text: 'Colored text', colorBuilder: (_) => Colors.red),
        ),
      );

      final textWidget = tester.widget<Text>(find.text('Colored text'));
      expect(textWidget.style?.color, Colors.red);
    });

    testWidgets('uses the platform-native monospace font family', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(const CarbonCodeText(text: 'const x = 1;')),
      );

      final textWidget = tester.widget<Text>(find.text('const x = 1;'));
      expect(textWidget.style?.fontFamily, carbonSystemMonospaceFontFamily);
    });

    testWidgets('.rich colors only the span wrapped in withColor', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          CarbonCodeText.rich(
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
