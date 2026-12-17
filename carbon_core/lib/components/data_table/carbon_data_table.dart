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

/// {@category Data table}
library;

import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Column definition for [CarbonDataTable].
class CarbonDataTableColumn {
  const CarbonDataTableColumn({
    required this.key,
    required this.label,
    this.sortable = true,
    this.width,
    this.cellBuilder,
  });

  final String key;
  final String label;
  final bool sortable;
  final double? width;
  final Widget Function(BuildContext context, Object? value, int rowIndex)?
  cellBuilder;
}

/// Carbon-styled, theme-aware data table with optional sortable columns.
class CarbonDataTable extends StatefulWidget {
  const CarbonDataTable({
    super.key,
    required this.columns,
    this.rows = const <Map<String, Object?>>[],
    this.title,
    this.description,
    this.emptyMessage = 'No data available',
    this.rowHeight,
    this.onRowTap,
  });

  final List<CarbonDataTableColumn> columns;
  final List<Map<String, Object?>> rows;
  final String? title;
  final String? description;
  final String emptyMessage;
  final double? rowHeight;
  final ValueChanged<Map<String, Object?>>? onRowTap;

  @override
  State<CarbonDataTable> createState() => _CarbonDataTableState();
}

class _CarbonDataTableState extends State<CarbonDataTable> {
  int? _sortColumnIndex;
  bool _ascending = true;

  @override
  Widget build(BuildContext context) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).dataTable;
    final rows = _sortedRows();

    return Container(
      decoration: BoxDecoration(
        color: tokens.colorBg,
        border: Border.all(
          color: tokens.colorBorder,
          width: tokens.borderWidth,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.title != null || widget.description != null)
            _buildTitle(context),
          if (widget.columns.isEmpty)
            _buildEmptyState(context, widget.emptyMessage)
          else
            _buildTable(context, rows),
        ],
      ),
    );
  }

  Widget _buildTitle(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).dataTable;
    final space = theme.spaceScheme(context);

    return Padding(
      padding: EdgeInsets.all(space.fixedMedium),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.title case final title?)
            Text(
              title,
              style: theme.typographyTokens
                  .typeHeadingMedium(context)
                  .copyWith(color: tokens.colorText),
            ),
          if (widget.description case final description?) ...[
            if (widget.title != null)
              SizedBox(height: space.fixedTwoExtraSmall),
            Text(
              description,
              style: theme.typographyTokens
                  .typeBodyDefaultMedium(context)
                  .copyWith(color: tokens.colorTextSecondary),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildTable(BuildContext context, List<Map<String, Object?>> rows) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).dataTable;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Table(
        defaultColumnWidth: const IntrinsicColumnWidth(),
        columnWidths: {
          for (var i = 0; i < widget.columns.length; i++)
            if (widget.columns[i].width != null)
              i: FixedColumnWidth(widget.columns[i].width!),
        },
        defaultVerticalAlignment: TableCellVerticalAlignment.middle,
        children: [
          TableRow(
            decoration: BoxDecoration(
              color: tokens.colorHeaderBg,
              border: Border(bottom: BorderSide(color: tokens.colorBorder)),
            ),
            children: [
              for (var i = 0; i < widget.columns.length; i++)
                _buildHeader(context, widget.columns[i], i),
            ],
          ),
          if (rows.isEmpty)
            TableRow(
              children: [
                Padding(
                  padding: EdgeInsets.all(tokens.spaceCellPaddingInline),
                  child: Text(
                    widget.emptyMessage,
                    style: theme.typographyTokens
                        .typeBodyDefaultMedium(context)
                        .copyWith(color: tokens.colorTextSecondary),
                  ),
                ),
                for (var i = 1; i < widget.columns.length; i++)
                  const SizedBox.shrink(),
              ],
            )
          else
            for (var rowIndex = 0; rowIndex < rows.length; rowIndex++)
              _buildRow(context, rows[rowIndex], rowIndex),
        ],
      ),
    );
  }

  Widget _buildHeader(
    BuildContext context,
    CarbonDataTableColumn column,
    int columnIndex,
  ) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).dataTable;
    final colors = theme.colorScheme(context);
    final activeSort = _sortColumnIndex == columnIndex;

    return InkWell(
      onTap: column.sortable ? () => _sort(columnIndex) : null,
      hoverColor: tokens.colorRowHoverBg,
      child: Container(
        constraints: BoxConstraints(minHeight: tokens.sizeHeaderHeight),
        padding: EdgeInsets.symmetric(
          horizontal: tokens.spaceCellPaddingInline,
        ),
        alignment: Alignment.centerLeft,
        child: Row(
          children: [
            Expanded(
              child: Text(
                column.label,
                overflow: TextOverflow.ellipsis,
                style: theme.typographyTokens
                    .typeBodyStrongMedium(context)
                    .copyWith(color: tokens.colorTextSecondary),
              ),
            ),
            if (column.sortable) ...[
              const SizedBox(width: 4),
              Icon(
                activeSort
                    ? (_ascending ? Icons.arrow_upward : Icons.arrow_downward)
                    : Icons.unfold_more,
                size: 16,
                color: activeSort ? colors.iconPrimary : colors.iconSecondary,
              ),
            ],
          ],
        ),
      ),
    );
  }

  TableRow _buildRow(
    BuildContext context,
    Map<String, Object?> row,
    int rowIndex,
  ) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).dataTable;

    return TableRow(
      decoration: BoxDecoration(
        color: tokens.colorBg,
        border: Border(bottom: BorderSide(color: tokens.colorBorder)),
      ),
      children: [
        for (final column in widget.columns)
          InkWell(
            onTap: widget.onRowTap == null ? null : () => widget.onRowTap!(row),
            hoverColor: tokens.colorRowHoverBg,
            child: Container(
              constraints: BoxConstraints(
                minHeight: widget.rowHeight ?? tokens.sizeRowHeight,
              ),
              padding: EdgeInsets.symmetric(
                horizontal: tokens.spaceCellPaddingInline,
              ),
              alignment: Alignment.centerLeft,
              child:
                  column.cellBuilder?.call(
                    context,
                    row[column.key],
                    rowIndex,
                  ) ??
                  Text(
                    row[column.key]?.toString() ?? '',
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: theme.typographyTokens
                        .typeBodyDefaultMedium(context)
                        .copyWith(color: tokens.colorText),
                  ),
            ),
          ),
      ],
    );
  }

  Widget _buildEmptyState(BuildContext context, String message) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).dataTable;
    return Padding(
      padding: EdgeInsets.all(tokens.spaceCellPaddingInline),
      child: Text(
        message,
        style: theme.typographyTokens
            .typeBodyDefaultMedium(context)
            .copyWith(color: tokens.colorTextSecondary),
      ),
    );
  }

  List<Map<String, Object?>> _sortedRows() {
    if (_sortColumnIndex == null ||
        _sortColumnIndex! >= widget.columns.length ||
        widget.rows.isEmpty) {
      return widget.rows;
    }
    final key = widget.columns[_sortColumnIndex!].key;
    final sorted = List<Map<String, Object?>>.of(widget.rows);
    sorted.sort((a, b) {
      final comparison = (a[key]?.toString() ?? '').compareTo(
        b[key]?.toString() ?? '',
      );
      return _ascending ? comparison : -comparison;
    });
    return sorted;
  }

  void _sort(int columnIndex) {
    setState(() {
      if (_sortColumnIndex == columnIndex) {
        _ascending = !_ascending;
      } else {
        _sortColumnIndex = columnIndex;
        _ascending = true;
      }
    });
  }
}
