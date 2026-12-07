library;
import 'config.dart';
import 'breakpoint.dart';

/// Dart port of `packages/grid/scss/_mixins.scss` (layout-oriented helpers).


double gridGutter({bool condensed = false, bool narrow = false}) {
  if (condensed) return GridConfig.gutterCondensed;
  if (narrow) return GridConfig.gutter / 2;
  return GridConfig.gutter;
}

double gridPaddingForBreakpoint(String breakpoint) {
  return marginForBreakpoint(breakpoint);
}

double columnWidthPercent({required int span, required int columns}) {
  if (columns <= 0) return 0;
  return (span.clamp(0, columns) / columns) * 100;
}
