import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:carbon_core/components/list_item/internal/carbon_list_item_types.dart';
import 'package:carbon_core/components/list_item/leading/carbon_list_item_leading.dart';
import 'package:carbon_core/components/list_item/carbon_card_item.dart';
import 'package:carbon_core/components/list_item/carbon_list_item.dart';
import 'package:carbon_core/components/list_item/carbon_small_card_item.dart';
import 'package:carbon_core/components/list_item/carbon_small_list_item.dart';
import 'package:carbon_core/components/list_item/trailing/carbon_list_item_trailing.dart';
import 'package:carbon_core/components/skeleton/internal/carbon_skeleton_layout.dart';
import 'package:carbon_core/components/skeleton/carbon_skeleton.dart';
import 'package:carbon_theme_contract/config/component/carbon_card_item_config.dart';
import 'package:carbon_theme_contract/config/carbon_theme_config_model.dart';
import '../../helpers/async_image_test_helpers.dart';
import '../../helpers/testable_widget_helper.dart';

BorderRadius _listItemBorderRadius(WidgetTester tester) {
  final container = tester
      .widgetList<Container>(find.byType(Container))
      .firstWhere(
        (widget) =>
            widget.decoration is BoxDecoration &&
            (widget.decoration! as BoxDecoration).borderRadius != null,
      );

  return (container.decoration! as BoxDecoration).borderRadius! as BorderRadius;
}

void main() {
  group('CarbonCardItem', () {
    testWidgets(
      'delegates to CarbonListItem with default-size card configuration',
      (tester) async {
        await tester.pumpWidget(
          testableWidget(
            const CarbonCardItem(
              label: 'Plan 200 Go',
              overline: 'Mobile',
              extraLabel: 'Sans engagement',
              description: '5G incluse',
              helperText: 'Voir conditions',
              decoration: CarbonListItemDecorationOutlined(),
              boldLabel: true,
              enable: false,
            ),
          ),
        );

        final listItem = tester.widget<CarbonListItem>(find.byType(CarbonListItem));

        expect(listItem.label, 'Plan 200 Go');
        expect(listItem.size, CarbonListItemSize.defaultSize);
        expect(listItem.overline, 'Mobile');
        expect(listItem.extraLabel, 'Sans engagement');
        expect(listItem.description, '5G incluse');
        expect(listItem.helperText, 'Voir conditions');
        expect(listItem.boldLabel, isTrue);
        expect(listItem.enable, isFalse);
        expect(listItem.card, isTrue);
        expect(listItem.decoration, isA<CarbonListItemDecorationOutlined>());
      },
    );

    testWidgets(
      'labelContent constructor delegates custom content to CarbonListItem',
      (tester) async {
        await tester.pumpWidget(
          testableWidget(
            CarbonCardItem.labelContent(
              labelContent: (context, state) => const Text('Custom label'),
              description: '5G incluse',
            ),
          ),
        );

        final listItem = tester.widget<CarbonListItem>(find.byType(CarbonListItem));

        expect(listItem.label, isNull);
        expect(listItem.labelContent, isNotNull);
        expect(listItem.card, isTrue);
        expect(find.text('Custom label'), findsOneWidget);
      },
    );

    testWidgets('is tappable and announced as a button when interactive', (
      tester,
    ) async {
      final semanticsHandle = tester.ensureSemantics();
      var tapCount = 0;

      await tester.pumpWidget(
        testableWidget(
          CarbonCardItem(label: 'Voir le détail', onTap: () => tapCount++),
        ),
      );

      expect(find.bySemanticsLabel('Voir le détail'), findsOneWidget);

      await tester.tap(find.text('Voir le détail'));
      await tester.pumpAndSettle();

      expect(tapCount, 1);
      semanticsHandle.dispose();
    });

    testWidgets('renders stacked trailing text without expanding vertically', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          const CarbonCardItem(
            label: 'Plan 200 Go',
            trailing: CarbonListItemTrailingText(
              CarbonListItemTrailingLabelAndExtraLabel('99€', 'TTC'),
            ),
          ),
        ),
      );

      final stackedTrailingColumn = tester
          .widgetList<Column>(find.byType(Column))
          .firstWhere(
            (column) =>
                column.crossAxisAlignment == CrossAxisAlignment.end &&
                column.mainAxisSize == MainAxisSize.min &&
                column.children.length == 2 &&
                column.children.every((child) => child is Text),
          );

      expect(stackedTrailingColumn.mainAxisSize, MainAxisSize.min);
    });

    testWidgets('keeps card mode enabled when rounded config is false', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          const CarbonThemeConfigModel(
            cardItem: CarbonCardItemConfig(rounded: false),
            child: CarbonCardItem(label: 'Plan 200 Go'),
          ),
        ),
      );

      final listItem = tester.widget<CarbonListItem>(find.byType(CarbonListItem));

      expect(listItem.card, isTrue);
    });

    testWidgets('uses the card-item rounded radius from theme config', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          const CarbonThemeConfigModel(
            cardItem: CarbonCardItemConfig(rounded: false),
            child: CarbonCardItem(label: 'Plan 200 Go'),
          ),
        ),
      );

      final defaultRadius = _listItemBorderRadius(tester).topLeft.x;

      await tester.pumpWidget(
        testableWidget(
          const CarbonThemeConfigModel(
            cardItem: CarbonCardItemConfig(rounded: true),
            child: CarbonCardItem(label: 'Plan 200 Go'),
          ),
        ),
      );

      final roundedRadius = _listItemBorderRadius(tester).topLeft.x;

      expect(roundedRadius, greaterThan(defaultRadius));
    });

    testWidgets('passes belowTextContent to CarbonListItem', (tester) async {
      await tester.pumpWidget(
        testableWidget(
          CarbonCardItem(
            label: 'Main label',
            description: 'Description',
            belowTextContent: (context, state) =>
                const Text('Below text content'),
          ),
        ),
      );

      expect(find.text('Below text content'), findsOneWidget);

      final listItem = tester.widget<CarbonListItem>(find.byType(CarbonListItem));
      expect(listItem.belowTextContent, isNotNull);
    });

    testWidgets('passes bottomContent to CarbonListItem', (tester) async {
      await tester.pumpWidget(
        testableWidget(
          CarbonCardItem(
            label: 'Main label',
            bottomContent: (context, state) =>
                const Text('Bottom content', key: Key('bottom-content')),
          ),
        ),
      );

      expect(find.byKey(const Key('bottom-content')), findsOneWidget);

      final listItem = tester.widget<CarbonListItem>(find.byType(CarbonListItem));
      expect(listItem.bottomContent, isNotNull);
    });
  });

  group('CarbonSmallCardItem', () {
    testWidgets(
      'delegates to CarbonListItem with restricted small-card content',
      (tester) async {
        await tester.pumpWidget(
          testableWidget(
            const CarbonSmallCardItem(
              label: 'Paiement',
              description: 'Facture du mois',
              trailing: CarbonSmallListItemTrailingText('99€'),
              decoration: CarbonListItemDecorationBackgroundOnInteraction(),
            ),
          ),
        );

        final listItem = tester.widget<CarbonListItem>(find.byType(CarbonListItem));

        expect(listItem.label, 'Paiement');
        expect(listItem.size, CarbonListItemSize.smallSize);
        expect(listItem.description, 'Facture du mois');
        expect(listItem.extraLabel, isNull);
        expect(listItem.card, isTrue);
        expect(
          listItem.decoration,
          isA<CarbonListItemDecorationBackgroundOnInteraction>(),
        );
        expect(listItem.trailing, isA<CarbonListItemTrailingCustom>());
      },
    );

    testWidgets('is tappable and announced as a button when interactive', (
      tester,
    ) async {
      final semanticsHandle = tester.ensureSemantics();
      var tapCount = 0;

      await tester.pumpWidget(
        testableWidget(
          CarbonSmallCardItem(label: 'Détails facture', onTap: () => tapCount++),
        ),
      );

      expect(find.bySemanticsLabel('Détails facture'), findsOneWidget);

      await tester.tap(find.text('Détails facture'));
      await tester.pumpAndSettle();

      expect(tapCount, 1);
      semanticsHandle.dispose();
    });

    testWidgets('uses the card-item rounded radius in small card items', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          const CarbonThemeConfigModel(
            cardItem: CarbonCardItemConfig(rounded: false),
            child: CarbonSmallCardItem(label: 'Paiement'),
          ),
        ),
      );

      final defaultRadius = _listItemBorderRadius(tester).topLeft.x;

      await tester.pumpWidget(
        testableWidget(
          const CarbonThemeConfigModel(
            cardItem: CarbonCardItemConfig(rounded: true),
            child: CarbonSmallCardItem(label: 'Paiement'),
          ),
        ),
      );

      final roundedRadius = _listItemBorderRadius(tester).topLeft.x;

      expect(roundedRadius, greaterThan(defaultRadius));
    });
  });

  group('skeleton', () {
    testWidgets('forwards the skeleton to the underlying list item', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          const CarbonCardItem(
            label: 'Skeleton card',
            skeleton: true,
          ),
        ),
      );

      final layout = tester.widget<CarbonSkeletonLayout>(
        find.byType(CarbonSkeletonLayout),
      );
      expect(layout.visible, isTrue);
    });
  });

  group('async image', () {
    testWidgets('CarbonCardItem shows the placeholder while loading', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          CarbonCardItem(
            label: 'Async card',
            leading: CarbonListItemLeadingImage.provider(
              provider: NeverCompletingImageProvider(),
              placeholder: const SizedBox(
                key: Key('placeholder'),
                width: 10,
                height: 10,
              ),
            ),
          ),
        ),
      );
      await tester.pump();

      expect(find.byKey(const Key('placeholder')), findsOneWidget);
    });

    testWidgets('CarbonSmallCardItem shows the placeholder while loading', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          CarbonSmallCardItem(
            label: 'Async small card',
            trailing: CarbonSmallListItemTrailingImage.provider(
              provider: NeverCompletingImageProvider(),
              placeholder: const SizedBox(
                key: Key('placeholder'),
                width: 10,
                height: 10,
              ),
            ),
          ),
        ),
      );
      await tester.pump();

      expect(find.byKey(const Key('placeholder')), findsOneWidget);
    });
  });
}
