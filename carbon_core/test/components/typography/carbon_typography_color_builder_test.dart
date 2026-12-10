import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:carbon_core/components/typography/carbon_annotated_text.dart';
import 'package:carbon_core/components/typography/carbon_body_text.dart';
import 'package:carbon_core/components/typography/carbon_code_text.dart';
import 'package:carbon_core/components/typography/carbon_display_text.dart';
import 'package:carbon_core/components/typography/carbon_heading_text.dart';
import 'package:carbon_core/components/typography/carbon_label_text.dart';
import 'package:carbon_core/theme/carbon_theme_tweak.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

import '../../helpers/testable_widget_helper.dart';

void main() {
  final plainConstructors = {
    'display': CarbonDisplayText.new,
    'heading': CarbonHeadingText.new,
    'body': CarbonBodyText.new,
    'label': CarbonLabelText.new,
    'code': CarbonCodeText.new,
  };
  final richConstructors = {
    'display': CarbonDisplayText.rich,
    'heading': CarbonHeadingText.rich,
    'body': CarbonBodyText.rich,
    'label': CarbonLabelText.rich,
    'code': CarbonCodeText.rich,
  };

  Color positive(BuildContext context) =>
      CarbonTheme.of(context).colorScheme(context).contentStatusPositive;

  Color baseColor(Text text) =>
      (text.textSpan?.style?.color ?? text.style?.color)!;

  for (final name in plainConstructors.keys) {
    for (final rich in [false, true]) {
      Widget label({Color? Function(BuildContext)? colorBuilder}) => rich
          ? richConstructors[name]!(
              text: buildCarbonAnnotatedText((builder) {
                builder.append('Base ');
                builder.withColor(
                  (context) => CarbonTheme.of(
                    context,
                  ).colorScheme(context).contentStatusNegative,
                  () => builder.append('Segment'),
                );
              }),
              colorBuilder: colorBuilder,
            )
          : plainConstructors[name]!(text: 'Base', colorBuilder: colorBuilder);

      testWidgets(
        '$name rich=$rich resolves app callback in each local context',
        (tester) async {
          var calls = 0;
          final child = label(
            colorBuilder: (context) {
              calls++;
              return positive(context);
            },
          );
          await tester.pumpWidget(
            testableWidget(
              Column(
                children: [
                  child,
                  CarbonThemeTweak(
                    tweak: CarbonThemeTweakType.invert,
                    child: child,
                  ),
                ],
              ),
            ),
          );
          final texts = find.byType(Text);
          expect(calls, 2);
          expect(texts, findsNWidgets(2));
          final colors = <Color>[];
          for (final element in texts.evaluate()) {
            final text = element.widget as Text;
            expect(baseColor(text), positive(element));
            colors.add(baseColor(text));
            if (rich) {
              final spans = (text.textSpan! as TextSpan).children!;
              expect(spans.first.style?.color, positive(element));
              expect(
                spans.last.style?.color,
                CarbonTheme.of(
                  element,
                ).colorScheme(element).contentStatusNegative,
              );
            }
          }
          expect(colors.first, isNot(colors.last));
        },
      );

      testWidgets('$name rich=$rich resolves fixed colors and null fallbacks', (
        tester,
      ) async {
        for (final builder in <Color? Function(BuildContext)?>[
          null,
          (_) => null,
          (_) => Colors.red,
        ]) {
          await tester.pumpWidget(testableWidget(label(colorBuilder: builder)));
          final context = tester.element(find.byType(Text));
          expect(
            baseColor(tester.widget<Text>(find.byType(Text))),
            builder?.call(context) ??
                CarbonTheme.of(context).colorScheme(context).contentDefault,
          );
        }
      });

      testWidgets(
        '$name rich=$rich updates reused text when local theme changes',
        (tester) async {
          final child = label(colorBuilder: positive);
          final colors = <Color>[];
          for (final tweak in [
            CarbonThemeTweakType.forceLight,
            CarbonThemeTweakType.forceDark,
          ]) {
            await tester.pumpWidget(
              testableWidget(CarbonThemeTweak(tweak: tweak, child: child)),
            );
            final context = tester.element(find.byType(Text));
            final color = baseColor(tester.widget<Text>(find.byType(Text)));
            expect(color, positive(context));
            colors.add(color);
          }
          expect(colors.first, isNot(colors.last));
        },
      );
    }
  }
}
