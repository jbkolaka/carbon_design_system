import 'package:flutter/widgets.dart';

import '../../themes/variables.dart';

/// Layout and color values of the line chart.
abstract final class CLineChartStyles {
  /// Width of the Y-axis label gutter.
  static const double yAxisGutter = spacing09;

  /// Height of the X-axis label gutter.
  static const double xAxisGutter = spacing06;

  /// Thickness of a series line.
  static const double lineWidth = spacing01;

  /// Radius of a data point marker.
  static const double pointRadius = spacing02;

  /// Number of horizontal grid lines.
  static const int gridLineCount = 4;

  /// Number of vertical grid intervals.
  static const int verticalGridLineCount = 4;

  /// Gap between the legend entries.
  static const double legendSpacing = spacing05;

  /// Gap between a legend swatch and its label.
  static const double legendSwatchSpacing = spacing03;

  /// Size of the legend swatch.
  static const double legendSwatchSize = spacing04;

  /// Default opacity for filled area beneath lines.
  static const double defaultAreaOpacity = 0.20;

  /// The categorical chart palette of the active theme (14 colors).
  static List<Color> categoricalPalette(AppThemeTokens tokens) =>
      CColors.chartCategorical;
}
