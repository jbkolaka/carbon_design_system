/// Dart port of `packages/grid/scss/_config.scss`.

library;

class GridBreakpoint {
  const GridBreakpoint({
    required this.columns,
    required this.margin,
    required this.width,
  });

  final int columns;
  final double margin;
  final double width;
}

class GridConfig {
  const GridConfig._();

  static const String prefix = 'cds';
  static const int flexGridColumns = 16;
  static const double gutter = 32.0; // 2rem
  static const double gutterCondensed = 1.0; // 0.0625rem

  static const Map<String, GridBreakpoint> gridBreakpoints = {
    'sm': GridBreakpoint(columns: 4, margin: 0, width: 320),
    'md': GridBreakpoint(columns: 8, margin: 16, width: 672),
    'lg': GridBreakpoint(columns: 16, margin: 16, width: 1056),
    'xlg': GridBreakpoint(columns: 16, margin: 16, width: 1312),
    'max': GridBreakpoint(columns: 16, margin: 24, width: 1584),
  };
}
