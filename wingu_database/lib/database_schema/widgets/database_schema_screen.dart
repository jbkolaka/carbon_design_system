//
// Software Name: Carbon Design System Flutter
// SPDX-FileCopyrightText: Copyright (c) IBM Corp.
// SPDX-License-Identifier: Apache-2.0
//
// This software is licensed under the Apache-2.0 license,
// the text of which is available at https://www.apache.org/licenses/LICENSE-2.0.
//
// Software description: Wingu Database app using Carbon Design System Flutter.
//

import 'package:carbon_core/components/grid/carbon_grid.dart';
import 'package:carbon_core/components/treeview/carbon_treeview.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wingu_database/core/breakpoint.dart';
import 'package:wingu_database/database_schema/view_models/database_schema_view_model.dart';

/// Database schema feature screen.
///
/// Displays the database schema tree view and the details of the active
/// node. The screen's only input is its view model.
class DatabaseSchemaScreen extends StatefulWidget {
  const DatabaseSchemaScreen({super.key, required this.viewModel});

  final DatabaseSchemaViewModel viewModel;

  @override
  State<DatabaseSchemaScreen> createState() => _DatabaseSchemaScreenState();
}

class _DatabaseSchemaScreenState extends State<DatabaseSchemaScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final colors = theme.colorScheme(context);
    final spacing = theme.spaceScheme(context);
    final shellTokens = theme.componentsTokens(context).uiShell;

    return Scaffold(
      backgroundColor: colors.bgPrimary,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final breakpoint = breakpointLabel(constraints.maxWidth);
          final isSmall = breakpoint == 'sm';

          final treePanel = Container(
            constraints: BoxConstraints(
              minHeight: isSmall ? 0 : constraints.maxHeight,
            ),
            decoration: BoxDecoration(
              color: shellTokens.colorPanelBg,
              border: Border(
                right: isSmall
                    ? BorderSide.none
                    : BorderSide(color: shellTokens.colorPanelBorder),
                bottom: isSmall
                    ? BorderSide(color: shellTokens.colorPanelBorder)
                    : BorderSide.none,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: EdgeInsets.all(spacing.paddingInlineMedium),
                  child: Text(
                    'Databases',
                    style: theme.typographyTokens
                        .typeHeadingSmall(context)
                        .copyWith(color: colors.contentDefault),
                  ),
                ),
                Divider(height: 1, color: shellTokens.colorPanelBorder),
                CarbonTreeView(
                  label: 'Database schema',
                  nodes: widget.viewModel.schema,
                  selectionMode: CarbonTreeViewSelectionMode.single,
                  initialExpandedIds: const {'db-prod'},
                  initialActiveId: 'db-prod',
                  onNodeActivate: widget.viewModel.onNodeActivate,
                ),
              ],
            ),
          );

          final contentPanel = Padding(
            padding: EdgeInsets.all(spacing.paddingInlineMedium),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ListenableBuilder(
                  listenable: widget.viewModel,
                  builder: (context, child) {
                    return Text(
                      widget.viewModel.selectedLabel,
                      style: theme.typographyTokens
                          .typeHeadingSmall(context)
                          .copyWith(color: colors.contentDefault),
                    );
                  },
                ),
                SizedBox(height: spacing.paddingBlockMedium),
                Text(
                  'Breakpoint: $breakpoint (${constraints.maxWidth.round()}px)',
                  style: theme.typographyTokens
                      .typeBodyDefaultSmall(context)
                      .copyWith(color: colors.contentMuted),
                ),
                SizedBox(height: spacing.paddingBlockMedium),
                Text(
                  'Select a database, table, or column from the tree view.',
                  style: theme.typographyTokens
                      .typeBodyDefaultMedium(context)
                      .copyWith(color: colors.contentMuted),
                ),
              ],
            ),
          );

          return SingleChildScrollView(
            child: CarbonGrid(
              fullWidth: true,
              padding: EdgeInsets.zero,
              children: [
                CarbonColumn(
                  sm: 4,
                  md: 3,
                  lg: 4,
                  xlg: 4,
                  max: 4,
                  child: treePanel,
                ),
                CarbonColumn(
                  sm: 4,
                  md: 5,
                  lg: 12,
                  xlg: 12,
                  max: 12,
                  child: contentPanel,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
