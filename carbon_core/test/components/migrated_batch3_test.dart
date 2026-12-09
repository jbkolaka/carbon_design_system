import 'package:carbon_core/components/contained_list/carbon_contained_list.dart';
import 'package:carbon_core/components/data_table/carbon_data_table.dart';
import 'package:carbon_core/components/date_picker/carbon_date_picker.dart';
import 'package:carbon_core/components/dropdown/carbon_dropdown.dart';
import 'package:carbon_core/components/file_upload/carbon_file_upload.dart';
import 'package:carbon_core/components/md_writer/carbon_md_writer.dart';
import 'package:carbon_core/components/pagination/carbon_pagination.dart';
import 'package:carbon_core/components/select/carbon_select.dart';
import 'package:carbon_core/components/slider/carbon_slider.dart';
import 'package:carbon_core/components/structured_list/carbon_structured_list.dart';
import 'package:carbon_core/components/treeview/carbon_treeview.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/testable_widget_helper.dart';

void main() {
  testWidgets('CarbonContainedList renders label and handles item tap', (
    tester,
  ) async {
    CarbonContainedListItem? tapped;

    await tester.pumpWidget(
      testableWidget(
        CarbonContainedList(
          label: 'List title',
          items: const [
            CarbonContainedListItem(label: 'Alpha', value: 'a'),
            CarbonContainedListItem(label: 'Beta', value: 'b'),
          ],
          onItemTap: (item) => tapped = item,
        ),
      ),
    );

    expect(find.text('List title'), findsOneWidget);
    expect(find.text('Alpha'), findsOneWidget);
    expect(find.text('Beta'), findsOneWidget);

    await tester.tap(find.text('Alpha'));
    await tester.pump();
    expect(tapped?.value, 'a');
  });

  testWidgets('CarbonDataTable renders columns, rows, and empty state', (
    tester,
  ) async {
    await tester.pumpWidget(
      testableWidget(
        CarbonDataTable(
          title: 'Inventory',
          columns: const [
            CarbonDataTableColumn(key: 'name', label: 'Name'),
            CarbonDataTableColumn(key: 'qty', label: 'Qty'),
          ],
          rows: const [
            {'name': 'Nodes', 'qty': 12},
            {'name': 'Pods', 'qty': 48},
          ],
        ),
      ),
    );

    expect(find.text('Inventory'), findsOneWidget);
    expect(find.text('Nodes'), findsOneWidget);
    expect(find.text('48'), findsOneWidget);
  });

  testWidgets('Dropdown, Select, DatePicker, Pagination, Slider render', (
    tester,
  ) async {
    int? page;

    await tester.pumpWidget(
      testableWidget(
        SingleChildScrollView(
          child: Column(
            children: [
              const CarbonDropdown<String>(
                label: 'Environment',
                items: [
                  CarbonDropdownItem(value: 'prod', label: 'Production'),
                  CarbonDropdownItem(value: 'dev', label: 'Development'),
                ],
              ),
              const CarbonSelect<String>(
                label: 'Region',
                items: [
                  CarbonSelectItem(value: 'us', label: 'US East'),
                  CarbonSelectItem(value: 'eu', label: 'EU Central'),
                ],
              ),
              const CarbonDatePicker(label: 'Start date'),
              CarbonPagination(
                totalItems: 50,
                pageSize: 10,
                onPageChanged: (p) => page = p,
              ),
              const CarbonSlider(label: 'Threshold', value: 25),
            ],
          ),
        ),
      ),
    );

    expect(find.text('Environment'), findsOneWidget);
    expect(find.text('Region'), findsOneWidget);
    expect(find.text('Start date'), findsOneWidget);
    expect(find.text('Threshold'), findsOneWidget);
    expect(page, isNull);
  });

  testWidgets('FileUpload, MdWriter, StructuredList, TreeView render', (
    tester,
  ) async {
    int? selectedRow;
    String? selectedNode;

    await tester.pumpWidget(
      testableWidget(
        SingleChildScrollView(
          child: Column(
            children: [
              const CarbonFileUpload(
                initialFiles: [
                  CarbonFileUploadFile(
                    id: '1',
                    name: 'report.pdf',
                    sizeBytes: 2048,
                  ),
                ],
              ),
              const SizedBox(
                height: 280,
                child: CarbonMdWriter(initialMarkdown: '# Heading'),
              ),
              CarbonStructuredList(
                selection: true,
                onSelectionChange: (index) => selectedRow = index,
                children: [
                  CarbonStructuredListHead(
                    children: [
                      CarbonStructuredListRow(
                        head: true,
                        children: [CarbonStructuredListCell.text('Col', head: true)],
                      ),
                    ],
                  ),
                  CarbonStructuredListBody(
                    children: [
                      CarbonStructuredListRow(
                        children: [CarbonStructuredListCell.text('Row 1')],
                      ),
                    ],
                  ),
                ],
              ),
              CarbonTreeView(
                nodes: const [
                  CarbonTreeViewNode(
                    id: 'root',
                    label: 'Root node',
                    children: [
                      CarbonTreeViewNode(id: 'leaf', label: 'Leaf node'),
                    ],
                  ),
                ],
                initialExpandedIds: const {'root'},
                onSelectionChanged: (ids) =>
                    selectedNode = ids.isEmpty ? null : ids.first,
              ),
            ],
          ),
        ),
      ),
    );

    expect(find.text('report.pdf'), findsOneWidget);
    expect(find.text('Row 1'), findsOneWidget);
    expect(find.text('Root node'), findsOneWidget);
    expect(find.text('Leaf node'), findsOneWidget);

    await tester.ensureVisible(find.text('Row 1'));
    await tester.tap(find.text('Row 1'));
    await tester.ensureVisible(find.text('Leaf node'));
    await tester.tap(find.text('Leaf node'));
    await tester.pump();

    expect(selectedRow, 0);
    expect(selectedNode, 'leaf');
  });
}
