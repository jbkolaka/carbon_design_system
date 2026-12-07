import 'package:flutter/widgets.dart';

import '../../themes/variables.dart';

/// Layout, typography, and color tokens for [CBubbleChart].
abstract final class CBubbleChartStyles {
  /// Width reserved for the Y-axis label gutter.
  static const double yAxisGutter = spacing09;

  /// Height reserved for the X-axis label gutter.
  static const double xAxisGutter = spacing06;

  /// Stroke width for normal bubble outlines.
  static const double bubbleStrokeWidth = spacing01;

  /// Stroke width for highlighted or hovered bubbles.
  static const double bubbleActiveStrokeWidth = 2.5;

  /// Default fill opacity for bubble interiors adhering to Carbon design.
  static const double bubbleFillOpacity = 0.70;

  /// Number of horizontal grid intervals.
  static const int horizontalGridLineCount = 4;

  /// Number of vertical grid intervals.
  static const int verticalGridLineCount = 4;

  /// Spacing between individual legend items.
  static const double legendSpacing = spacing05;

  /// Spacing between a legend item's colored swatch and its label.
  static const double legendSwatchSpacing = spacing03;

  /// Diameter of the legend circular swatch.
  static const double legendSwatchSize = spacing04;

  /// Retrieves the 14-color Carbon categorical chart palette for the active theme.
  ///
  /// Uses the shared Carbon categorical palette for every theme.
  static List<Color> categoricalPalette(AppThemeTokens tokens) =>
      CColors.chartCategorical;
}
