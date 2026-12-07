import 'package:flutter/widgets.dart';

import '../../themes/variables.dart';

/// Layout and styling tokens for [CBarChart].
abstract final class CBarChartStyles {
  /// Width reserved for the Y-axis label gutter.
  static const double yAxisGutter = spacing09;

  /// Height reserved for the X-axis label gutter.
  static const double xAxisGutter = spacing06;

  /// Number of numerical value grid intervals.
  static const int gridLineCount = 4;

  /// Fraction of category slot allocated as outer margin/padding (0.0 - 1.0).
  static const double groupPaddingRatio = 0.24;

  /// Spacing between bars within a single grouped category.
  static const double barPadding = spacing01;

  /// Maximum thickness of a bar in logical pixels.
  static const double maxBarThickness = 48.0;

  /// Minimum thickness of a bar in logical pixels.
  static const double minBarThickness = 4.0;

  /// Spacing between individual legend items.
  static const double legendSpacing = spacing05;

  /// Spacing between a legend item swatch and its label.
  static const double legendSwatchSpacing = spacing03;

  /// Size of the rectangular legend swatch.
  static const double legendSwatchSize = spacing04;

  /// Retrieves the 14-color Carbon categorical chart palette for the active theme.
  static List<Color> categoricalPalette(AppThemeTokens tokens) =>
      CColors.chartCategorical;
}
