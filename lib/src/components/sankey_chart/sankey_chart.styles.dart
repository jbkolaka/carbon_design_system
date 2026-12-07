import 'package:flutter/widgets.dart';

import '../../themes/variables.dart';

/// Layout and styling constants for [CSankeyChart] adhering to Carbon Design tokens.
abstract final class CSankeyChartStyles {
  /// Default width of a node bar.
  static const double defaultNodeWidth = spacing05;

  /// Default vertical gap between nodes in the same column.
  static const double defaultNodePadding = spacing04;

  /// Minimum height for any node to remain visually selectable and readable.
  static const double minNodeHeight = spacing03;

  /// Default opacity for unhovered flow links.
  static const double linkOpacity = 0.40;

  /// Default opacity for hovered flow links.
  static const double hoveredLinkOpacity = 0.75;

  /// Gap between legend items.
  static const double legendSpacing = spacing05;

  /// Size of the color swatch in the legend.
  static const double legendSwatchSize = spacing04;

  /// Gap between a legend swatch and its text label.
  static const double legendSwatchSpacing = spacing03;

  /// The Carbon 14-color categorical chart palette matching the active theme.
  static List<Color> categoricalPalette(AppThemeTokens tokens) =>
      CColors.chartCategorical;
}
