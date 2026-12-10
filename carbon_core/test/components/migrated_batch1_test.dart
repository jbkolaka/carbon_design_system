import 'package:carbon_core/components/accordion/carbon_accordion.dart';
import 'package:carbon_core/components/ai_label/carbon_ai_agent_icon.dart';
import 'package:carbon_core/components/ai_label/carbon_ai_label.dart';
import 'package:carbon_core/components/code_snippet/carbon_code_snippet.dart';
import 'package:carbon_core/components/form/carbon_form.dart';
import 'package:carbon_core/components/grid/carbon_grid.dart';
import 'package:carbon_core/components/inline_loading/carbon_inline_loading.dart';
import 'package:carbon_core/components/layout/carbon_layout.dart';
import 'package:carbon_core/components/list/carbon_list.dart';
import 'package:carbon_core/components/loading/carbon_loading.dart';
import 'package:carbon_core/components/progress_bar/carbon_progress_bar.dart';
import 'package:carbon_core/components/resize_handle/carbon_resize_handle.dart';
import 'package:carbon_core/components/stack/carbon_stack.dart';
import 'package:carbon_core/components/tile/carbon_tile.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/testable_widget_helper.dart';

void main() {
  testWidgets('CarbonAccordion toggles expansion on tap', (tester) async {
    CarbonAccordionExpansion? lastEvent;

    await tester.pumpWidget(
      testableWidget(
        CarbonAccordion(
          items: const [
            CarbonAccordionItem(
              title: 'Section 1',
              content: Text('Body 1'),
            ),
            CarbonAccordionItem(
              title: 'Section 2',
              content: Text('Body 2'),
            ),
          ],
          onExpansionChanged: (e) => lastEvent = e,
        ),
      ),
    );

    expect(find.text('Section 1'), findsOneWidget);
    await tester.tap(find.text('Section 1'));
    await tester.pumpAndSettle();

    expect(lastEvent?.index, 0);
    expect(lastEvent?.isExpanded, isTrue);
    expect(find.text('Body 1'), findsOneWidget);
  });

  testWidgets('CarbonAiLabel renders and toggles panel', (tester) async {
    bool? opened;

    await tester.pumpWidget(
      testableWidget(
        CarbonAiLabel(
          content: const Text('Model details'),
          onOpenChanged: (v) => opened = v,
        ),
      ),
    );

    expect(find.text('AI'), findsOneWidget);
    expect(find.byType(CarbonAiAgentIcon), findsOneWidget);
    await tester.tap(find.text('AI'));
    await tester.pumpAndSettle();
    expect(opened, isTrue);
    expect(find.text('Model details'), findsOneWidget);
  });

  testWidgets('CarbonCodeSnippet renders code variants', (tester) async {
    await tester.pumpWidget(
      testableWidget(
        const Column(
          children: [
            CarbonCodeSnippet(code: 'flutter test'),
            CarbonCodeSnippet(
              code: 'inlineCode',
              type: CarbonCodeSnippetType.inline,
            ),
            CarbonCodeSnippet(
              code: 'line 1\nline 2\nline 3\nline 4\nline 5',
              type: CarbonCodeSnippetType.multi,
              maxCollapsedRows: 3,
            ),
          ],
        ),
      ),
    );

    expect(find.text('flutter test'), findsOneWidget);
    expect(find.text('inlineCode'), findsOneWidget);
    expect(find.text('Show more'), findsOneWidget);
  });

  testWidgets('CarbonForm, Grid, Stack, Layout, List, and Tile render', (
    tester,
  ) async {
    await tester.pumpWidget(
      testableWidget(
        SingleChildScrollView(
          child: CarbonForm(
            type: CarbonFormType.group,
            children: [
              const CarbonLayout(
                child: CarbonTile(
                  label: 'Eyebrow',
                  title: 'Tile title',
                  description: 'Tile description',
                ),
              ),
              CarbonGrid(
                children: const [
                  CarbonColumn(span: 2, child: Text('Col A')),
                  CarbonColumn(span: 2, child: Text('Col B')),
                ],
              ),
              const CarbonStack(
                gap: 8,
                children: [Text('Stack 1'), Text('Stack 2')],
              ),
              const CarbonList(
                ordered: true,
                items: [
                  CarbonListItem(child: Text('First item')),
                  CarbonListItem(child: Text('Second item')),
                ],
              ),
            ],
          ),
        ),
      ),
    );

    expect(find.text('Tile title'), findsOneWidget);
    expect(find.text('Col A'), findsOneWidget);
    expect(find.text('Stack 1'), findsOneWidget);
    expect(find.text('1.'), findsOneWidget);
    expect(find.text('First item'), findsOneWidget);
  });

  testWidgets('Loading, InlineLoading, ProgressBar, and ResizeHandle render', (
    tester,
  ) async {
    double dragged = 0;

    await tester.pumpWidget(
      testableWidget(
        Column(
          children: [
            const CarbonLoading(withOverlay: false, small: true),
            const CarbonInlineLoading(
              status: CarbonInlineLoadingStatus.finished,
              description: 'Done',
            ),
            const CarbonProgressBar(
              label: 'Upload',
              value: 45,
              helperText: '45%',
            ),
            CarbonResizeHandle(
              direction: CarbonResizeHandleDirection.vertical,
              onDrag: (delta) => dragged += delta,
            ),
          ],
        ),
      ),
    );

    expect(find.text('Done'), findsOneWidget);
    expect(find.text('Upload'), findsOneWidget);
    expect(find.byType(CarbonResizeHandle), findsOneWidget);
    expect(dragged, 0);
  });
}
