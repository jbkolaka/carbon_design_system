import 'package:flutter/widgets.dart';

import 'mixins.dart';
import 'css_grid.dart';

/// Dart/Flutter port of Carbon Flex Grid (`scss/_flex-grid.scss`).

class CFlexGrid extends StatelessWidget {
  const CFlexGrid({
    super.key,
    required this.children,
    this.fullWidth = false,
    this.condensed = false,
    this.narrow = false,
    this.padding,
  });

  final List<CColumn> children;
  final bool fullWidth;
  final bool condensed;
  final bool narrow;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    // Implemented using Wrap to preserve responsive spans; structure mirrors
    // Carbon's flex-grid intent (row/column spans with gutters).
    return CCssGrid(
      fullWidth: fullWidth,
      condensed: condensed,
      narrow: narrow,
      padding: padding,
      children: children,
    );
  }
}

class CRow extends StatelessWidget {
  const CRow({super.key, required this.children, this.condensed = false, this.narrow = false});
  final List<Widget> children;
  final bool condensed;
  final bool narrow;

  @override
  Widget build(BuildContext context) {
    final gutter = gridGutter(condensed: condensed, narrow: narrow);
    return Wrap(spacing: gutter, runSpacing: gutter, children: children);
  }
}
