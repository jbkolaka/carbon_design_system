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

import 'package:carbon_core/components/bubble_chart/internal/carbon_bubble_chart_painter.dart';
import 'package:carbon_core/components/utilities/chart_utils.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_chart_tokens.dart';
import 'package:carbon_global_raw_tokens/dimension_raw_tokens.dart';
import 'package:material_ui/material_ui.dart';

/// 3-dimensional bubble data point for [CarbonBubbleChart].
class CarbonBubbleChartPoint {
  const CarbonBubbleChartPoint({
    required this.x,
    required this.y,
    required this.value,
    this.label,
  });

  final double x;
  final double y;
  final double value;
  final String? label;
}

/// Named categorical series of bubbles in [CarbonBubbleChart].
class CarbonBubbleChartSeries {
  const CarbonBubbleChartSeries({
    required this.name,
    required this.points,
    this.color,
  });

  final String name;
  final List<CarbonBubbleChartPoint> points;
  final Color? color;
}

/// Carbon Design System Bubble Chart widget.
///
/// Visualizes 3-dimensional data points (X, Y, magnitude) across series with
/// interactive legend filtering and hover tooltips.
class CarbonBubbleChart extends StatefulWidget {
  const CarbonBubbleChart({
    super.key,
    required this.series,
    this.title,
    this.xAxisLabel,
    this.yAxisLabel,
    this.xAxisLabels = const <String>[],
    this.showLegend = true,
    this.showGridLines = true,
    this.showAxes = true,
    this.minRadius = 6.0,
    this.maxRadius = 28.0,
    this.bubbleOpacity = 0.70,
    this.height = 320.0,
    this.onBubbleTap,
  });

  final List<CarbonBubbleChartSeries> series;
  final String? title;
  final String? xAxisLabel;
  final String? yAxisLabel;
  final List<String> xAxisLabels;
  final bool showLegend;
  final bool showGridLines;
  final bool showAxes;
  final double minRadius;
  final double maxRadius;
  final double bubbleOpacity;
  final double height;
  final void Function(
    CarbonBubbleChartSeries series,
    CarbonBubbleChartPoint point,
  )?
  onBubbleTap;

  @override
  State<CarbonBubbleChart> createState() => _CarbonBubbleChartState();
}

class _CarbonBubbleChartState extends State<CarbonBubbleChart> {
  CarbonHoveredBubble? _hoveredBubble;
  final Set<String> _hiddenSeries = <String>{};

  List<CarbonBubbleChartSeries> get _visibleSeries =>
      widget.series.where((s) => !_hiddenSeries.contains(s.name)).toList();

  void _toggleSeries(String seriesName) {
    setState(() {
      if (_hiddenSeries.contains(seriesName)) {
        _hiddenSeries.remove(seriesName);
      } else if (_hiddenSeries.length + 1 < widget.series.length) {
        _hiddenSeries.add(seriesName);
      } else {
        _hiddenSeries.clear();
      }
      _hoveredBubble = null;
    });
  }

  void _onHover(Offset localPosition, Size canvasSize, List<Color> palette) {
    final chartRect = calculateBubbleChartRect(canvasSize);
    if (!chartRect.contains(localPosition)) {
      if (_hoveredBubble != null) {
        setState(() => _hoveredBubble = null);
      }
      return;
    }

    final activeSeries = _visibleSeries;
    final bounds = calculateBubbleBounds(activeSeries);
    if (bounds == null) return;

    CarbonHoveredBubble? closest;
    double minCenterDist = double.infinity;

    for (int sIdx = 0; sIdx < activeSeries.length; sIdx++) {
      final s = activeSeries[sIdx];
      final color = s.color ?? palette[sIdx % palette.length];
      for (int pIdx = 0; pIdx < s.points.length; pIdx++) {
        final p = s.points[pIdx];
        final center = bubblePointToCanvas(p, bounds, chartRect);
        final radius = calculateBubbleRadius(
          p.value,
          bounds.minValue,
          bounds.maxValue,
          widget.minRadius,
          widget.maxRadius,
        );
        final dist = (center - localPosition).distance;
        if (dist <= radius + 4.0 && dist < minCenterDist) {
          minCenterDist = dist;
          closest = CarbonHoveredBubble(
            series: s,
            point: p,
            seriesColor: color,
            canvasPosition: center,
            radius: radius,
            pointIndex: pIdx,
          );
        }
      }
    }

    if (closest != _hoveredBubble) {
      setState(() => _hoveredBubble = closest);
    }
  }

  void _onExit() {
    if (_hoveredBubble != null) {
      setState(() => _hoveredBubble = null);
    }
  }

  void _onTap() {
    if (_hoveredBubble != null) {
      widget.onBubbleTap?.call(_hoveredBubble!.series, _hoveredBubble!.point);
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

    return LayoutBuilder(
      builder: (context, constraints) {
        final chartWidth = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : 400.0;
        final chartSize = Size(chartWidth, widget.height);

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
                            isCircularSwatch: true,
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
                        _onHover(event.localPosition, chartSize, palette),
                    onExit: (_) => _onExit(),
                    child: GestureDetector(
                      onTapDown: (details) {
                        _onHover(details.localPosition, chartSize, palette);
                        _onTap();
                      },
                      onPanUpdate: (details) =>
                          _onHover(details.localPosition, chartSize, palette),
                      onPanEnd: (_) => _onExit(),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          CustomPaint(
                            size: chartSize,
                            painter: CarbonBubbleChartPainter(
                              visibleSeries: _visibleSeries,
                              xAxisLabels: widget.xAxisLabels,
                              xAxisLabel: widget.xAxisLabel,
                              yAxisLabel: widget.yAxisLabel,
                              showGridLines: widget.showGridLines,
                              showAxes: widget.showAxes,
                              minRadius: widget.minRadius,
                              maxRadius: widget.maxRadius,
                              bubbleOpacity: widget.bubbleOpacity,
                              chartTokens: chartTokens,
                              colorScheme: colors,
                              palette: palette,
                              hoveredBubble: _hoveredBubble,
                            ),
                          ),
                          if (_hoveredBubble != null)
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
    final hb = _hoveredBubble!;
    final pos = hb.canvasPosition;
    const tooltipWidth = 160.0;
    const tooltipHeight = 84.0;

    double left = pos.dx - (tooltipWidth / 2);
    double top = pos.dy - hb.radius - tooltipHeight - 10;

    if (left < 8) left = 8;
    if (left + tooltipWidth > canvasSize.width - 8) {
      left = canvasSize.width - tooltipWidth - 8;
    }
    if (top < 0) {
      top = pos.dy + hb.radius + 10;
    }

    final xLabel =
        hb.point.label ??
        (widget.xAxisLabels.length > hb.pointIndex
            ? widget.xAxisLabels[hb.pointIndex]
            : CarbonChartUtils.formatValue(hb.point.x));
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
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: hb.seriesColor,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 6),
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
          SizedBox(height: theme.spaceScheme(context).fixedTwoExtraSmall),
          Text('X: $xLabel', style: tooltipStyle),
          Text(
            'Y: ${CarbonChartUtils.formatValue(hb.point.y)}',
            style: tooltipStyle,
          ),
          Text(
            'Size: ${CarbonChartUtils.formatValue(hb.point.value)}',
            style: theme.typographyTokens
                .typeLabelModerateMedium(context)
                .copyWith(color: tooltipStyle.color),
          ),
        ],
      ),
    );
  }
}
