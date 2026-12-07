import 'package:flutter/widgets.dart';

import 'breakpoint.dart';
import 'config.dart';
import 'mixins.dart';

/// Dart/Flutter port of Carbon CSS Grid (`scss/_css-grid.scss`).

class CCssGrid extends StatelessWidget {
  const CCssGrid({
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
    final width = MediaQuery.sizeOf(context).width;
    final bp = breakpointForWidth(width);
    final cols = columnCountForBreakpoint(bp);
    final margin = gridPaddingForBreakpoint(bp);
    final gutter = gridGutter(condensed: condensed, narrow: narrow);

    Widget content = LayoutBuilder(builder: (context, constraints) {
      final maxWidth = fullWidth ? constraints.maxWidth : (GridConfig.gridBreakpoints[largestBreakpointName()]?.width ?? constraints.maxWidth);
      final innerWidth = (fullWidth ? constraints.maxWidth : maxWidth).clamp(0.0, constraints.maxWidth);
      final contentWidth = innerWidth - (margin * 2);
      final colWidth = cols > 0 ? (contentWidth - gutter * (cols - 1)) / cols : contentWidth;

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
    });

    return content;
  }

  double _spanWidth(CColumn column, String bp, int cols, double colWidth, double gutter) {
    final span = column.spanFor(bp).clamp(1, cols);
    return (colWidth * span) + (gutter * (span - 1));
  }
}

class CColumn extends StatelessWidget {
  const CColumn({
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
    switch (breakpoint) {
      case 'max':
        return max ?? xlg ?? lg ?? md ?? sm ?? span;
      case 'xlg':
        return xlg ?? lg ?? md ?? sm ?? span;
      case 'lg':
        return lg ?? md ?? sm ?? span;
      case 'md':
        return md ?? sm ?? span;
      case 'sm':
      default:
        return sm ?? span;
    }
  }

  @override
  Widget build(BuildContext context) => child;
}
