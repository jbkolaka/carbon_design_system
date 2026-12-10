import 'package:carbon_core/components/breadcrumb/carbon_breadcrumb.dart';
import 'package:carbon_core/components/breadcrumb/carbon_breadcrumb_item.dart';
import 'package:carbon_core/components/content_switcher/carbon_content_switcher.dart';
import 'package:carbon_core/components/menu/carbon_menu.dart';
import 'package:carbon_core/components/menu_button/carbon_menu_button.dart';
import 'package:carbon_core/components/modal/carbon_modal.dart';
import 'package:carbon_core/components/notification/carbon_notification.dart';
import 'package:carbon_core/components/notification/carbon_notification_action_button.dart';
import 'package:carbon_core/components/overflow_menu/carbon_overflow_menu_button.dart';
import 'package:carbon_core/components/overflow_menu/carbon_overflow_menu_item.dart';
import 'package:carbon_core/components/popover/carbon_popover.dart';
import 'package:carbon_core/components/search/carbon_search.dart';
import 'package:carbon_core/components/step_progress_indicator/carbon_step_progress_indicator.dart';
import 'package:carbon_core/components/tabs/carbon_tabs.dart';
import 'package:carbon_core/components/toggle_tip/carbon_toggle_tip.dart';
import 'package:carbon_core/components/tooltip/carbon_tooltip.dart';
import 'package:carbon_core/components/ui_shell/carbon_ui_shell.dart';
import 'package:carbon_core/components/ui_shell_header/carbon_ui_shell_header.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/testable_widget_helper.dart';

void main() {
  testWidgets('Bundled SVG assets load cleanly', (tester) async {
    for (final asset in const [
      'packages/carbon_core/assets/icons/16/checkmark--filled.svg',
      'packages/carbon_core/assets/icons/16/close--filled.svg',
      'packages/carbon_core/assets/icons/16/error--filled.svg',
      'packages/carbon_core/assets/icons/16/information.svg',
      'packages/carbon_core/assets/icons/16/warning--filled.svg',
    ]) {
      final data = await rootBundle.loadString(asset);
      expect(data, contains('<svg'));
    }
  });

  testWidgets('CarbonBreadcrumb renders crumbs', (tester) async {
    await tester.pumpWidget(
      testableWidget(
        CarbonBreadcrumb(
          children: [
            CarbonBreadcrumbItem(onTap: () {}, child: const Text('Home')),
            CarbonBreadcrumbItem(
              onTap: () {},
              isCurrentPage: true,
              child: const Text('Details'),
            ),
          ],
        ),
      ),
    );

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Details'), findsOneWidget);
  });

  testWidgets('CarbonContentSwitcher and CarbonTabs switch selection', (
    tester,
  ) async {
    int? switcherIdx;
    int? tabIdx;

    await tester.pumpWidget(
      testableWidget(
        Column(
          children: [
            CarbonContentSwitcher(
              options: const [
                CarbonContentSwitcherOption(
                  label: 'Day',
                  content: Text('Day view'),
                ),
                CarbonContentSwitcherOption(
                  label: 'Week',
                  content: Text('Week view'),
                ),
              ],
              onSelectionChanged: (i) => switcherIdx = i,
            ),
            CarbonTabs(
              tabs: const [
                CarbonTabItem(id: 'a', label: 'Tab A', content: Text('Panel A')),
                CarbonTabItem(id: 'b', label: 'Tab B', content: Text('Panel B')),
              ],
              onChanged: (i) => tabIdx = i,
            ),
          ],
        ),
      ),
    );

    expect(find.text('Day view'), findsOneWidget);
    expect(find.text('Panel A'), findsOneWidget);

    await tester.tap(find.text('Week'));
    await tester.tap(find.text('Tab B'));
    await tester.pumpAndSettle();

    expect(switcherIdx, 1);
    expect(find.text('Week view'), findsOneWidget);
    expect(tabIdx, 1);
    expect(find.text('Panel B'), findsOneWidget);
  });

  testWidgets('Notification, Modal, Search, StepProgressIndicator render', (
    tester,
  ) async {
    String? searched;

    await tester.pumpWidget(
      testableWidget(
        SingleChildScrollView(
          child: Column(
            children: [
              CarbonNotification.inline(
                title: const Text('Saved'),
                subtitle: const Text('Changes synced'),
                kind: CarbonNotificationKind.success,
                hideCloseButton: true,
                actions: [
                  CarbonNotificationActionButton(
                    onTap: () {},
                    child: const Text('Undo'),
                  ),
                ],
              ),
              const CarbonNotification.toast(
                title: Text('Notice'),
                subtitle: Text('Background job'),
                caption: Text('Just now'),
                hideCloseButton: true,
              ),
              CarbonSearch(
                label: 'Filter',
                onChange: (v) => searched = v,
              ),
              const CarbonStepProgressIndicator(
                currentIndex: 1,
                steps: [
                  CarbonProgressStep(label: 'Step 1', complete: true),
                  CarbonProgressStep(label: 'Step 2', current: true),
                ],
              ),
              CarbonModal(
                title: 'Confirm',
                description: 'Archive record',
                body: const Text('Proceed?'),
                actions: [
                  CarbonModalAction(label: 'Cancel', onPressed: () {}),
                  CarbonModalAction(
                    label: 'Confirm action',
                    kind: CarbonModalActionKind.primary,
                    onPressed: () {},
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );

    expect(find.text('Saved'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);
    expect(find.text('Notice'), findsOneWidget);
    expect(find.text('Step 1'), findsOneWidget);
    expect(find.text('Confirm'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'carbon');
    expect(searched, 'carbon');
  });

  testWidgets('Menu, MenuButton, OverflowMenu, Popover, ToggleTip, Tooltip render',
      (tester) async {

    await tester.pumpWidget(
      testableWidget(
        Column(
          children: [
            CarbonMenuButton(
              label: 'Actions',
              items: const [
                CarbonMenuItem(label: 'Edit', value: 'edit'),
                CarbonMenuDivider(),
                CarbonMenuItem(
                  label: 'Delete',
                  value: 'delete',
                  kind: CarbonMenuItemKind.danger,
                ),
              ],
            ),
            CarbonOverflowMenuButton(
              icon: const Icon(Icons.more_vert),
              items: const [CarbonOverflowMenuItem(child: Text('Item 1'))],
            ),
            const CarbonPopover(
              trigger: Text('Trigger'),
              content: CarbonPopoverContent(child: Text('Popover body')),
            ),
            const CarbonToggleTip(
              label: 'More info',
              bodyText: 'Tip body',
            ),
            const CarbonTooltip(
              label: 'Helper tooltip',
              child: Text('Hover target'),
            ),
          ],
        ),
      ),
    );

    expect(find.text('Actions'), findsOneWidget);
    expect(find.text('Trigger'), findsOneWidget);
    expect(find.text('Hover target'), findsOneWidget);
  });

  testWidgets('CarbonUiShell and CarbonUiShellHeader render', (tester) async {
    await tester.pumpWidget(
      testableWidget(
        Scaffold(
          appBar: const CarbonUiShellHeader(
            prefix: 'IBM',
            title: 'Carbon',
            links: [CarbonUiShellHeaderLink(label: 'Docs', isCurrent: true)],
          ),
          body: CarbonUiShell(
            title: 'Workspace',
            items: const [
              CarbonUiShellNavItem(label: 'Overview', icon: Icons.dashboard),
              CarbonUiShellNavItem(label: 'Metrics', icon: Icons.show_chart),
            ],
            child: const Text('Shell Content'),
          ),
        ),
      ),
    );

    expect(find.text('IBM'), findsOneWidget);
    expect(find.text('Docs'), findsOneWidget);
    expect(find.text('Overview'), findsOneWidget);
    expect(find.text('Shell Content'), findsOneWidget);
  });
}
