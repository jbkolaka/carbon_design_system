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

/// {@category Charts}
library;

import 'package:carbon_core/components/bar_chart/internal/carbon_bar_chart_painter.dart';
import 'package:carbon_core/components/utilities/chart_utils.dart';
import 'package:carbon_global_raw_tokens/dimension_raw_tokens.dart';
import 'package:carbon_global_raw_tokens/opacity_raw_tokens.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_chart_tokens.dart';
import 'package:material_ui/material_ui.dart';

/// Layout variant for [CarbonBarChart].
enum CarbonBarChartVariant {
  /// Single series rendered with categorical bars.
  simple,

  /// Side-by-side comparison across multiple series per category.
  grouped,

  /// Series stacked cumulatively within each category.
  stacked,
}

/// Axis orientation for [CarbonBarChart].
enum CarbonBarChartOrientation {
  /// Vertical columns rising along the Y axis.
  vertical,

  /// Horizontal bars extending along the X axis.
  horizontal,
}

/// Single category-value bar item inside a [CarbonBarChartSeries].
class CarbonBarChartItem {
  const CarbonBarChartItem({
    required this.category,
    required this.value,
    this.label,
  });

  /// Category label aligned with the categorical axis.
  final String category;

  /// Numerical magnitude along the value axis.
  final double value;

  /// Optional auxiliary description shown in the tooltip.
  final String? label;
}

/// Named series of bars in a [CarbonBarChart].
class CarbonBarChartSeries {
  const CarbonBarChartSeries({
    required this.name,
    required this.items,
    this.color,
  });

  /// Series name displayed in legends and tooltips.
  final String name;

  /// Category items belonging to this series.
  final List<CarbonBarChartItem> items;

  /// Optional color override; defaults to the categorical chart palette.
  final Color? color;
}

/// Carbon Design System Bar Chart widget.
///
/// Supports simple, grouped, and stacked visualizations in vertical and
/// horizontal orientations with interactive legend filtering and tooltips.
class CarbonBarChart extends StatefulWidget {
  const CarbonBarChart({
    super.key,
    required this.series,
    this.variant = CarbonBarChartVariant.grouped,
    this.orientation = CarbonBarChartOrientation.vertical,
    this.categories = const <String>[],
    this.title,
    this.xAxisLabel,
    this.yAxisLabel,
    this.showLegend = true,
    this.showGridLines = true,
    this.showAxes = true,
    this.barCornerRadius = 0.0,
    this.height = 320.0,
    this.onBarTap,
  });

  final List<CarbonBarChartSeries> series;
  final CarbonBarChartVariant variant;
  final CarbonBarChartOrientation orientation;
  final List<String> categories;
  final String? title;
  final String? xAxisLabel;
  final String? yAxisLabel;
  final bool showLegend;
  final bool showGridLines;
  final bool showAxes;
  final double barCornerRadius;
  final double height;
  final void Function(CarbonBarChartSeries series, CarbonBarChartItem item)?
  onBarTap;

  @override
  State<CarbonBarChart> createState() => _CarbonBarChartState();
}

class _CarbonBarChartState extends State<CarbonBarChart> {
  CarbonHoveredBar? _hoveredBar;
  final Set<String> _hiddenSeries = <String>{};
  List<CarbonBoundBar> _cachedBars = const [];

  List<CarbonBarChartSeries> get _visibleSeries =>
      widget.series.where((s) => !_hiddenSeries.contains(s.name)).toList();

  List<String> get _resolvedCategories {
    if (widget.categories.isNotEmpty) {
      return widget.categories;
    }
    final seen = <String>{};
    final ordered = <String>[];
    for (final s in widget.series) {
      for (final item in s.items) {
        if (seen.add(item.category)) {
          ordered.add(item.category);
        }
      }
    }
    return ordered;
  }

  void _toggleSeries(String seriesName) {
    setState(() {
      if (_hiddenSeries.contains(seriesName)) {
        _hiddenSeries.remove(seriesName);
      } else if (_hiddenSeries.length + 1 < widget.series.length) {
        _hiddenSeries.add(seriesName);
      } else {
        _hiddenSeries.clear();
      }
      _hoveredBar = null;
    });
  }

  void _onHover(Offset localPosition, Rect chartRect) {
    if (!chartRect.contains(localPosition)) {
      if (_hoveredBar != null) {
        setState(() => _hoveredBar = null);
      }
      return;
    }

    CarbonHoveredBar? match;
    for (final bar in _cachedBars) {
      if (bar.rect.contains(localPosition)) {
        match = CarbonHoveredBar(
          series: bar.series,
          item: bar.item,
          seriesColor: bar.color,
          barRect: bar.rect,
        );
        break;
      }
    }

    if (match != _hoveredBar) {
      setState(() => _hoveredBar = match);
    }
  }

  void _onExit() {
    if (_hoveredBar != null) {
      setState(() => _hoveredBar = null);
    }
  }

  void _onTap() {
    if (_hoveredBar != null) {
      widget.onBarTap?.call(_hoveredBar!.series, _hoveredBar!.item);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final chartTokens = theme.componentsTokens(context).chart;
    final colors = theme.colorScheme(context);
    final space = theme.spaceScheme(context);
    final typography = theme.typographyTokens;
    const palette = CarbonChartUtils.categoricalPalette;
    final categories = _resolvedCategories;
    final activeSeries = _visibleSeries;

    return LayoutBuilder(
      builder: (context, constraints) {
        final chartWidth = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : 400.0;
        final chartSize = Size(chartWidth, widget.height);
        final chartRect = calculateBarChartRect(
          chartSize,
          widget.orientation,
          categories,
        );

        _cachedBars = computeBars(
          variant: widget.variant,
          orientation: widget.orientation,
          visibleSeries: activeSeries,
          categories: categories,
          chartRect: chartRect,
          palette: palette,
        );

        return SizedBox(
          width: chartWidth,
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: chartTokens.spacePadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (widget.title != null && widget.title!.isNotEmpty) ...[
                  Padding(
                    padding: EdgeInsets.only(bottom: space.fixedExtraSmall),
                    child: Text(
                      widget.title!,
                      style: typography
                          .typeHeadingSmall(context)
                          .copyWith(color: chartTokens.colorTitle),
                    ),
                  ),
                ],
                if (widget.showLegend && widget.series.isNotEmpty) ...[
                  Padding(
                    padding: EdgeInsets.only(bottom: space.fixedSmall),
                    child: Wrap(
                      spacing: space.fixedMedium,
                      runSpacing: space.fixedExtraSmall,
                      children: [
                        for (int i = 0; i < widget.series.length; i++)
                          CarbonChartLegendItem(
                            name: widget.series[i].name,
                            color:
                                widget.series[i].color ??
                                palette[i % palette.length],
                            textColor: chartTokens.colorLabel,
                            swatchRadius: 1.0,
                            isDisabled: _hiddenSeries.contains(
                              widget.series[i].name,
                            ),
                            onTap: () => _toggleSeries(widget.series[i].name),
                          ),
                      ],
                    ),
                  ),
                ],
                SizedBox(
                  height: widget.height,
                  width: chartWidth,
                  child: MouseRegion(
                    onHover: (event) =>
                        _onHover(event.localPosition, chartRect),
                    onExit: (_) => _onExit(),
                    child: GestureDetector(
                      onTapDown: (details) {
                        _onHover(details.localPosition, chartRect);
                        _onTap();
                      },
                      onPanUpdate: (details) =>
                          _onHover(details.localPosition, chartRect),
                      onPanEnd: (_) => _onExit(),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          CustomPaint(
                            size: chartSize,
                            painter: CarbonBarChartPainter(
                              variant: widget.variant,
                              orientation: widget.orientation,
                              visibleSeries: activeSeries,
                              categories: categories,
                              chartRect: chartRect,
                              bars: _cachedBars,
                              showGridLines: widget.showGridLines,
                              showAxes: widget.showAxes,
                              barCornerRadius: widget.barCornerRadius,
                              xAxisLabel: widget.xAxisLabel,
                              yAxisLabel: widget.yAxisLabel,
                              chartTokens: chartTokens,
                              colorScheme: colors,
                              hoveredBar: _hoveredBar,
                            ),
                          ),
                          if (_hoveredBar != null)
                            _buildTooltip(chartTokens, chartSize),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTooltip(CarbonChartTokens chartTokens, Size canvasSize) {
    final theme = CarbonTheme.of(context);
    final hb = _hoveredBar!;
    final rect = hb.barRect;
    const tooltipWidth = 150.0;
    const tooltipHeight = 72.0;

    double left;
    double top;
    if (widget.orientation == CarbonBarChartOrientation.vertical) {
      left = rect.center.dx - (tooltipWidth / 2);
      top = rect.top - tooltipHeight - 8;
      if (top < 0) top = rect.bottom + 8;
    } else {
      left = rect.right + 8;
      top = rect.center.dy - (tooltipHeight / 2);
      if (left + tooltipWidth > canvasSize.width - 8) {
        left = rect.left - tooltipWidth - 8;
      }
    }

    if (left < 8) left = 8;
    if (left + tooltipWidth > canvasSize.width - 8) {
      left = canvasSize.width - tooltipWidth - 8;
    }
    if (top < 0) top = 0;
    if (top + tooltipHeight > canvasSize.height - 8) {
      top = canvasSize.height - tooltipHeight - 8;
    }

    final tooltipStyle = TextStyle(
      fontSize:
          DimensionRawTokens.dimension150 -
          DimensionRawTokens.dimensionOutOfSystem25,
      color: chartTokens.colorTooltipText,
    );

    return CarbonChartTooltipCard(
      left: left,
      top: top,
      width: tooltipWidth,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                width: DimensionRawTokens.dimension100,
                height: DimensionRawTokens.dimension100,
                decoration: BoxDecoration(
                  color: hb.seriesColor,
                  borderRadius: BorderRadius.circular(
                    DimensionRawTokens.dimensionOutOfSystem25,
                  ),
                ),
              ),
              const SizedBox(width: DimensionRawTokens.dimensionOutOfSystem150),
              Expanded(
                child: Text(
                  hb.series.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.typographyTokens
                      .typeLabelStrongMedium(context)
                      .copyWith(color: tooltipStyle.color),
                ),
              ),
            ],
          ),
          const SizedBox(height: DimensionRawTokens.dimension50),
          Text('Category: ${hb.item.category}', style: tooltipStyle),
          Text(
            'Value: ${CarbonChartUtils.formatValue(hb.item.value)}',
            style: theme.typographyTokens
                .typeLabelStrongMedium(context)
                .copyWith(color: tooltipStyle.color),
          ),
          if (hb.item.label != null && hb.item.label!.isNotEmpty)
            Text(
              hb.item.label!,
              style: tooltipStyle.copyWith(
                fontSize: DimensionRawTokens.dimensionOutOfSystem250,
                color: chartTokens.colorTooltipText.withValues(alpha: 0.85),
              ),
            ),
        ],
      ),
    );
  }
}
