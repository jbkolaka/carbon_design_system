import 'package:flutter/widgets.dart';

import '../../grid/index.dart' as grid;

export '../../grid/index.dart' show CColumn, CRow;

/// Carbon Grid component (Flutter port).
///
/// Wraps the Carbon grid implementation from `lib/src/grid/`.
class CGrid extends StatelessWidget {
  const CGrid({
    super.key,
    required this.children,
    this.fullWidth = false,
    this.condensed = false,
    this.narrow = false,
    this.padding,
  });

  final List<grid.CColumn> children;
  final bool fullWidth;
  final bool condensed;
  final bool narrow;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return grid.CCssGrid(
      fullWidth: fullWidth,
      condensed: condensed,
      narrow: narrow,
      padding: padding,
      children: children,
    );
  }
}
