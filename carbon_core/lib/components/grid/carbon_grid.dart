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

/// {@category Grid}
library;

import 'package:carbon_core/components/grid/internal/carbon_grid_config.dart';
import 'package:material_ui/material_ui.dart';

/// Carbon responsive grid container.
class CarbonGrid extends StatelessWidget {
  const CarbonGrid({
    super.key,
    required this.children,
    this.fullWidth = false,
    this.condensed = false,
    this.narrow = false,
    this.padding,
  });

  final List<CarbonColumn> children;
  final bool fullWidth;
  final bool condensed;
  final bool narrow;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final bp = CarbonGridConfig.breakpointForWidth(width);
    final cols = CarbonGridConfig.columnCountForBreakpoint(bp);
    final margin = CarbonGridConfig.marginForBreakpoint(bp);
    final gutter = CarbonGridConfig.gridGutter(
      condensed: condensed,
      narrow: narrow,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final maxBpWidth =
            CarbonGridConfig.gridBreakpoints.values.last.width;
        final maxWidth = fullWidth ? constraints.maxWidth : maxBpWidth;
        final innerWidth = (fullWidth ? constraints.maxWidth : maxWidth).clamp(
          0.0,
          constraints.maxWidth,
        );
        final contentWidth = (innerWidth - (margin * 2)).clamp(
          0.0,
          double.infinity,
        );
        final colWidth = cols > 0
            ? (contentWidth - gutter * (cols - 1)) / cols
            : contentWidth;

        return Center(
          child: SizedBox(
            width: innerWidth,
            child: Padding(
              padding: padding ?? EdgeInsets.symmetric(horizontal: margin),
              child: Wrap(
                spacing: gutter,
                runSpacing: gutter,
                children: [
                  for (final child in children)
                    SizedBox(
                      width: _spanWidth(child, bp, cols, colWidth, gutter),
                      child: child.child,
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  double _spanWidth(
    CarbonColumn column,
    String bp,
    int cols,
    double colWidth,
    double gutter,
  ) {
    final span = column.spanFor(bp).clamp(1, cols);
    return (colWidth * span) + (gutter * (span - 1));
  }
}

/// Flex row layout helper using Carbon grid gutters.
class CarbonRow extends StatelessWidget {
  const CarbonRow({
    super.key,
    required this.children,
    this.condensed = false,
    this.narrow = false,
  });

  final List<Widget> children;
  final bool condensed;
  final bool narrow;

  @override
  Widget build(BuildContext context) {
    final gutter = CarbonGridConfig.gridGutter(
      condensed: condensed,
      narrow: narrow,
    );
    return Wrap(spacing: gutter, runSpacing: gutter, children: children);
  }
}

/// Responsive column definition used inside [CarbonGrid].
class CarbonColumn extends StatelessWidget {
  const CarbonColumn({
    super.key,
    required this.child,
    this.span = 4,
    this.sm,
    this.md,
    this.lg,
    this.xlg,
    this.max,
  });

  final Widget child;
  final int span;
  final int? sm;
  final int? md;
  final int? lg;
  final int? xlg;
  final int? max;

  int spanFor(String breakpoint) {
    return switch (breakpoint) {
      'max' => max ?? xlg ?? lg ?? md ?? sm ?? span,
      'xlg' => xlg ?? lg ?? md ?? sm ?? span,
      'lg' => lg ?? md ?? sm ?? span,
      'md' => md ?? sm ?? span,
      'sm' || _ => sm ?? span,
    };
  }

  @override
  Widget build(BuildContext context) => child;
}
