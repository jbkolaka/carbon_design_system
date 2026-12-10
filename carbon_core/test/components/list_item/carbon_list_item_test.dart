import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:carbon_core/components/common/carbon_icon_status.dart';
import 'package:carbon_core/components/list_item/internal/carbon_list_item_types.dart';
import 'package:carbon_core/components/list_item/leading/carbon_list_item_leading.dart';
import 'package:carbon_core/components/list_item/carbon_list_item.dart';
import 'package:carbon_core/components/list_item/carbon_small_list_item.dart';
import 'package:carbon_core/components/list_item/trailing/carbon_list_item_trailing.dart';
import 'package:carbon_core/components/skeleton/internal/carbon_skeleton_layout.dart';
import 'package:carbon_core/components/skeleton/carbon_skeleton.dart';

import '../../helpers/async_image_test_helpers.dart';
import '../../helpers/testable_widget_helper.dart';

void main() {
  group('CarbonListItemIconSize', () {
    test(
      'exposes exactly the medium and large sizes for default-size items',
      () {
        // Default-size list/card items support two icon sizes only.
        expect(CarbonListItemIconSize.values, [
          CarbonListItemIconSize.medium,
          CarbonListItemIconSize.large,
        ]);
      },
    );
  });

  group('CarbonListItemImageSize', () {
    test(
      'exposes exactly the medium, large and extraLarge sizes for default-size items',
      () {
        // Default-size list/card items support three image sizes only.
        expect(CarbonListItemImageSize.values, [
          CarbonListItemImageSize.medium,
          CarbonListItemImageSize.large,
          CarbonListItemImageSize.extraLarge,
        ]);
      },
    );
  });

  group('CarbonListItem', () {
    testWidgets('keeps the provided configuration', (tester) async {
      await tester.pumpWidget(
        testableWidget(
          const CarbonListItem(
            label: 'Main label',
            overline: 'Category',
            extraLabel: 'Strong info',
            description: 'Additional detail',
            trailing: CarbonListItemTrailingText(
              CarbonListItemTrailingLabel('99€'),
            ),
            helperText: 'Helper text',
            boldLabel: true,
            enable: false,
            decoration: CarbonListItemDecorationOutlined(),
          ),
        ),
      );

      final listItem = tester.widget<CarbonListItem>(find.byType(CarbonListItem));

      expect(listItem.label, 'Main label');
      expect(listItem.size, CarbonListItemSize.defaultSize);
      expect(listItem.overline, 'Category');
      expect(listItem.extraLabel, 'Strong info');
      expect(listItem.description, 'Additional detail');
      expect(listItem.helperText, 'Helper text');
      expect(listItem.boldLabel, isTrue);
      expect(listItem.enable, isFalse);
      expect(listItem.card, isFalse);
      expect(listItem.decoration, isA<CarbonListItemDecorationOutlined>());
    });

    testWidgets('is tappable and announced as a button when interactive', (
      tester,
    ) async {
      final semanticsHandle = tester.ensureSemantics();
      var tapCount = 0;

      await tester.pumpWidget(
        testableWidget(
          CarbonListItem(label: 'Navigate', onTap: () => tapCount++),
        ),
      );

      expect(find.bySemanticsLabel('Navigate'), findsOneWidget);

      await tester.tap(find.text('Navigate'));
      await tester.pumpAndSettle();

      expect(tapCount, 1);
      semanticsHandle.dispose();
    });

    testWidgets('hides the leading slot when the Previous indicator is shown', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          CarbonListItem(
            label: 'Back',
            leading: CarbonListItemLeadingIcon(Positive()),
            indicator: const CarbonListItemIndicatorPrevious(),
            onTap: () {},
          ),
        ),
      );

      // The leading icon must not be rendered: the Previous indicator
      // takes over the start slot exclusively.
      expect(find.byType(SvgPicture), findsOneWidget);
    });

    testWidgets('renders labelContent instead of label when provided', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          CarbonListItem.labelContent(
            labelContent: (context, state) => const Text('Custom label'),
          ),
        ),
      );

      expect(find.text('Custom label'), findsOneWidget);

      final listItem = tester.widget<CarbonListItem>(find.byType(CarbonListItem));
      expect(listItem.label, isNull);
    });

    testWidgets('renders belowTextContent after the description', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          CarbonListItem(
            label: 'Main label',
            description: 'Description',
            belowTextContent: (context, state) =>
                const Text('Below text content'),
          ),
        ),
      );

      expect(find.text('Below text content'), findsOneWidget);
    });

    testWidgets('renders bottomContent below the main row', (tester) async {
      await tester.pumpWidget(
        testableWidget(
          CarbonListItem(
            label: 'Main label',
            bottomContent: (context, state) =>
                const Text('Bottom content', key: Key('bottom-content')),
          ),
        ),
      );

      expect(find.byKey(const Key('bottom-content')), findsOneWidget);
    });

    testWidgets('renders CarbonListItemTrailingContent with the control state', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          CarbonListItem(
            label: 'Main label',
            enable: false,
            trailing: CarbonListItemTrailingContent(
              (context, state) => Text(state.name),
            ),
          ),
        ),
      );

      expect(find.text('disabled'), findsOneWidget);
    });

    testWidgets('renders CarbonListItemLeadingContent with the control state', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          CarbonListItem(
            label: 'Main label',
            enable: false,
            leading: CarbonListItemLeadingContent(
              (context, state) => Text(state.name),
            ),
          ),
        ),
      );

      expect(find.text('disabled'), findsOneWidget);
    });

    testWidgets(
      'caps leading and trailing Content to sizeMaxSizeLeadingTrailingSlot',
      (tester) async {
        await tester.pumpWidget(
          testableWidget(
            CarbonListItem(
              label: 'Main label',
              leading: CarbonListItemLeadingContent(
                (context, state) =>
                    Container(color: Colors.red, width: 200, height: 200),
              ),
              trailing: CarbonListItemTrailingContent(
                (context, state) =>
                    Container(color: Colors.blue, width: 200, height: 200),
              ),
            ),
          ),
        );

        // Orange theme token value: dimension1200 = 96 dp.
        final redBox = find.byWidgetPredicate(
          (w) => w is Container && w.color == Colors.red,
        );
        final blueBox = find.byWidgetPredicate(
          (w) => w is Container && w.color == Colors.blue,
        );
        expect(tester.getSize(redBox), const Size(96, 96));
        expect(tester.getSize(blueBox), const Size(96, 96));
      },
    );

    testWidgets(
      'propagates the control state to labelContent, belowTextContent and '
      'bottomContent builders',
      (tester) async {
        await tester.pumpWidget(
          testableWidget(
            CarbonListItem.labelContent(
              labelContent: (context, state) => Text('label-${state.name}'),
              belowTextContent: (context, state) => Text('below-${state.name}'),
              bottomContent: (context, state) => Text('bottom-${state.name}'),
              enable: false,
            ),
          ),
        );

        expect(find.text('label-disabled'), findsOneWidget);
        expect(find.text('below-disabled'), findsOneWidget);
        expect(find.text('bottom-disabled'), findsOneWidget);
      },
    );
  });

  group('CarbonSmallListItem', () {
    testWidgets(
      'delegates to CarbonListItem with restricted small-item content',
      (tester) async {
        await tester.pumpWidget(
          testableWidget(
            const CarbonSmallListItem(
              label: 'Compact item',
              description: 'Secondary text',
              trailing: CarbonSmallListItemTrailingText('99€'),
              decoration: CarbonListItemDecorationBackgroundOnInteraction(),
            ),
          ),
        );

        final listItem = tester.widget<CarbonListItem>(find.byType(CarbonListItem));

        expect(listItem.label, 'Compact item');
        expect(listItem.size, CarbonListItemSize.smallSize);
        expect(listItem.description, 'Secondary text');
        expect(listItem.overline, isNull);
        expect(listItem.extraLabel, isNull);
        expect(listItem.card, isFalse);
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
          CarbonSmallListItem(label: 'Compact navigate', onTap: () => tapCount++),
        ),
      );

      expect(find.bySemanticsLabel('Compact navigate'), findsOneWidget);

      await tester.tap(find.text('Compact navigate'));
      await tester.pumpAndSettle();

      expect(tapCount, 1);
      semanticsHandle.dispose();
    });

    testWidgets(
      'always renders leading/trailing icons at the single small size',
      (tester) async {
        // CarbonSmallListItem has no icon-size parameter: leading and trailing
        // icons must render identically regardless of status.
        await tester.pumpWidget(
          testableWidget(
            CarbonSmallListItem(
              label: 'Compact icons',
              leading: CarbonSmallListItemLeadingIcon(Positive()),
              trailing: CarbonSmallListItemTrailingIcon(Negative()),
            ),
          ),
        );

        final sizes = tester
            .widgetList<SvgPicture>(find.byType(SvgPicture))
            .map((w) => w.width)
            .toSet();

        expect(
          sizes.length,
          1,
          reason: 'leading and trailing icons must share the same fixed size',
        );
      },
    );

    testWidgets('rounds small image slots when rounded is true', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          const CarbonSmallListItem(
            label: 'Rounded image',
            leading: CarbonSmallListItemLeadingImage(
              asset: 'assets/component/alert/tick-confirmation-fill.svg',
              rounded: true,
            ),
            trailing: CarbonSmallListItemTrailingImage(
              asset: 'assets/component/alert/tick-confirmation-fill.svg',
              rounded: true,
            ),
          ),
        ),
      );

      // Each rounded image is wrapped in a ClipRRect applying the
      // borderRadiusMediaRounded token.
      final clipRects = find.byType(ClipRRect);
      expect(clipRects, findsNWidgets(2));
    });

    testWidgets('keeps small image slots square when rounded is false', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          const CarbonSmallListItem(
            label: 'Square image',
            leading: CarbonSmallListItemLeadingImage(
              asset: 'assets/component/alert/tick-confirmation-fill.svg',
            ),
          ),
        ),
      );

      final svg = find.byType(SvgPicture);
      expect(svg, findsOneWidget);
      expect(
        find.ancestor(of: svg, matching: find.byType(ClipRRect)),
        findsNothing,
      );
    });

    testWidgets(
      'forwards enable into CarbonSmallListItemTrailingBadge and TrailingTag',
      (tester) async {
        await tester.pumpWidget(
          testableWidget(
            CarbonSmallListItem(
              label: 'Badge and tag',
              enable: false,
              trailing: CarbonSmallListItemTrailingBadge(
                (enable) => Text('badge-$enable'),
              ),
            ),
          ),
        );
        expect(find.text('badge-false'), findsOneWidget);

        await tester.pumpWidget(
          testableWidget(
            CarbonSmallListItem(
              label: 'Badge and tag',
              trailing: CarbonSmallListItemTrailingTag(
                (enable) => Text('tag-$enable'),
              ),
            ),
          ),
        );
        expect(find.text('tag-true'), findsOneWidget);
      },
    );
  });

  group('skeleton', () {
    testWidgets('shows the skeleton layout when a skeleton is provided', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          const CarbonListItem(
            label: 'Skeleton item',
            skeleton: true,
          ),
        ),
      );

      final layout = tester.widget<CarbonSkeletonLayout>(
        find.byType(CarbonSkeletonLayout),
      );
      expect(layout.visible, isTrue);
    });

    testWidgets('keeps the skeleton layout hidden by default', (tester) async {
      await tester.pumpWidget(
        testableWidget(const CarbonListItem(label: 'Plain item')),
      );

      final layout = tester.widget<CarbonSkeletonLayout>(
        find.byType(CarbonSkeletonLayout),
      );
      expect(layout.visible, isFalse);
    });
  });

  group('icon status Accent rejection', () {
    test('rejects Accent in leading and trailing icon slots', () {
      expect(
        () => CarbonListItemLeadingIcon(Accent()),
        throwsAssertionError,
        reason: 'CarbonListItemLeadingIcon must reject Accent',
      );
      expect(
        () => CarbonListItemTrailingIcon(Accent()),
        throwsAssertionError,
        reason: 'CarbonListItemTrailingIcon must reject Accent',
      );
      expect(
        () => CarbonSmallListItemLeadingIcon(Accent()),
        throwsAssertionError,
        reason: 'CarbonSmallListItemLeadingIcon must reject Accent',
      );
      expect(
        () => CarbonSmallListItemTrailingIcon(Accent()),
        throwsAssertionError,
        reason: 'CarbonSmallListItemTrailingIcon must reject Accent',
      );
    });

    test('accepts Neutral and functional statuses', () {
      expect(
        CarbonListItemLeadingIcon(Neutral(icon: 'assets/star.svg')),
        isA<CarbonListItemLeadingIcon>(),
      );
      expect(
        CarbonListItemTrailingIcon(Positive()),
        isA<CarbonListItemTrailingIcon>(),
      );
      expect(
        CarbonSmallListItemLeadingIcon(Info()),
        isA<CarbonSmallListItemLeadingIcon>(),
      );
      expect(
        CarbonSmallListItemTrailingIcon(Negative()),
        isA<CarbonSmallListItemTrailingIcon>(),
      );
    });
  });

  group('async image', () {
    test('provider constructors keep the provider and no asset', () {
      const leading = CarbonListItemLeadingImage.provider(
        provider: NetworkImage('https://example.test/a.png'),
      );
      const trailing = CarbonListItemTrailingImage.provider(
        provider: NetworkImage('https://example.test/b.png'),
      );

      expect(leading.asset, isNull);
      expect(leading.provider, isA<NetworkImage>());
      expect(trailing.asset, isNull);
      expect(trailing.provider, isA<NetworkImage>());
    });

    testWidgets('shows the placeholder while the image is loading', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          CarbonListItem(
            label: 'Async item',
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

    testWidgets('shows the resolved image once loading succeeds', (
      tester,
    ) async {
      final image = createTestImageSync();

      await tester.pumpWidget(
        testableWidget(
          CarbonListItem(
            label: 'Async item',
            leading: CarbonListItemLeadingImage.provider(
              provider: SucceedingImageProvider(image),
              placeholder: const SizedBox(
                key: Key('placeholder'),
                width: 10,
                height: 10,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('placeholder')), findsNothing);
    });

    testWidgets('keeps the placeholder when loading fails', (tester) async {
      await tester.pumpWidget(
        testableWidget(
          CarbonListItem(
            label: 'Async item',
            leading: CarbonListItemLeadingImage.provider(
              provider: FailingImageProvider(),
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

    testWidgets('exposes the semantics label of an async image', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(
        testableWidget(
          CarbonListItem(
            label: 'Async item',
            leading: CarbonListItemLeadingImage.provider(
              provider: NeverCompletingImageProvider(),
              semanticsLabel: 'Product photo',
            ),
          ),
        ),
      );

      // The label is merged into the item node by MergeSemantics, so read
      // the merged semantics instead of searching for a standalone label.
      final semantics = tester.getSemantics(find.text('Async item'));
      expect(semantics.label, contains('Product photo'));
      handle.dispose();
    });

    testWidgets('small list item supports async images', (tester) async {
      await tester.pumpWidget(
        testableWidget(
          CarbonSmallListItem(
            label: 'Async small item',
            leading: CarbonSmallListItemLeadingImage.provider(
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
