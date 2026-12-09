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

/// @nodoc
library;

/// Breakpoint specification for [CarbonGrid].
class CarbonGridBreakpoint {
  const CarbonGridBreakpoint({
    required this.columns,
    required this.margin,
    required this.width,
  });

  final int columns;
  final double margin;
  final double width;
}

/// Carbon grid configuration constants.
class CarbonGridConfig {
  const CarbonGridConfig._();

  static const int flexGridColumns = 16;
  static const double gutter = 32.0;
  static const double gutterCondensed = 1.0;

  static const Map<String, CarbonGridBreakpoint> gridBreakpoints = {
    'sm': CarbonGridBreakpoint(columns: 4, margin: 0, width: 320),
    'md': CarbonGridBreakpoint(columns: 8, margin: 16, width: 672),
    'lg': CarbonGridBreakpoint(columns: 16, margin: 16, width: 1056),
    'xlg': CarbonGridBreakpoint(columns: 16, margin: 16, width: 1312),
    'max': CarbonGridBreakpoint(columns: 16, margin: 24, width: 1584),
  };

  static double gridGutter({bool condensed = false, bool narrow = false}) {
    if (condensed) return gutterCondensed;
    if (narrow) return gutter / 2;
    return gutter;
  }

  static String breakpointForWidth(double width) {
    var current = gridBreakpoints.keys.first;
    for (final entry in gridBreakpoints.entries) {
      if (width >= entry.value.width) current = entry.key;
    }
    return current;
  }

  static int columnCountForBreakpoint(String name) {
    return gridBreakpoints[name]?.columns ?? flexGridColumns;
  }

  static double marginForBreakpoint(String name) {
    return gridBreakpoints[name]?.margin ?? 0;
  }
}
