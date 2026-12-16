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

import 'package:carbon_core/components/line_chart/internal/carbon_line_chart_painter.dart';
import 'package:carbon_core/components/utilities/chart_utils.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_chart_tokens.dart';
import 'package:carbon_global_raw_tokens/dimension_raw_tokens.dart';
import 'package:material_ui/material_ui.dart';

/// Rendering variant for [CarbonLineChart].
enum CarbonLineChartVariant {
  /// Single line visualization.
  simple,

  /// Multi-series overlaid lines.
  grouped,

  /// Cumulative stacked line / area visualization.
  stacked,
}

/// Single `(x, y)` data point in a [CarbonLineChartSeries].
class CarbonLineChartPoint {
  const CarbonLineChartPoint({required this.x, required this.y, this.label});

  final double x;
  final double y;
  final String? label;
}

/// Named data series rendered in [CarbonLineChart].
class CarbonLineChartSeries {
  const CarbonLineChartSeries({
    required this.name,
    required this.points,
    this.color,
  });

  final String name;
  final List<CarbonLineChartPoint> points;
  final Color? color;
}

/// Carbon Design System Line Chart widget.
///
/// Supports simple, grouped, and stacked lines, optional area fills, smooth
/// cubic interpolation, interactive series legend toggling, and hover tooltips.
class CarbonLineChart extends StatefulWidget {
  const CarbonLineChart({
    super.key,
    required this.series,
    this.variant = CarbonLineChartVariant.grouped,
    this.filledArea = false,
    this.areaOpacity = 0.20,
    this.title,
    this.xAxisLabel,
    this.xAxisLabels = const <String>[],
    this.yAxisLabel,
    this.showLegend = true,
    this.showGridLines = true,
    this.showAxes = true,
    this.showDataPoints = true,
    this.curveSmooth = false,
    this.height = 300.0,
    this.onPointTap,
  });

  final List<CarbonLineChartSeries> series;
  final CarbonLineChartVariant variant;
  final bool filledArea;
  final double areaOpacity;
  final String? title;
  final String? xAxisLabel;
  final List<String> xAxisLabels;
  final String? yAxisLabel;
  final bool showLegend;
  final bool showGridLines;
  final bool showAxes;
  final bool showDataPoints;
  final bool curveSmooth;
  final double height;
  final void Function(CarbonLineChartSeries series, CarbonLineChartPoint point)?
  onPointTap;

  @override
  State<CarbonLineChart> createState() => _CarbonLineChartState();
}

class _CarbonLineChartState extends State<CarbonLineChart> {
  CarbonHoveredLinePoint? _hoveredPoint;
  final Set<String> _hiddenSeries = <String>{};

  List<CarbonLineChartSeries> get _visibleSeries =>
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
      _hoveredPoint = null;
    });
  }

  void _onHover(Offset localPosition, Size canvasSize, List<Color> palette) {
    final chartRect = calculateLineChartRect(canvasSize);
    if (!chartRect.contains(localPosition)) {
      if (_hoveredPoint != null) {
        setState(() => _hoveredPoint = null);
      }
      return;
    }

    final processed = processLineSeries(_visibleSeries, widget.variant);
    final bounds = calculateLineBounds(processed);
    if (bounds == null) return;

    CarbonHoveredLinePoint? closest;
    double minDistance = double.infinity;

    for (int sIdx = 0; sIdx < processed.length; sIdx++) {
      final s = processed[sIdx];
      final color = s.originalSeries.color ?? palette[sIdx % palette.length];
      for (int pIdx = 0; pIdx < s.renderPoints.length; pIdx++) {
        final rp = s.renderPoints[pIdx];
        final canvasPos = linePointToCanvas(
          rp.x,
          rp.renderY,
          bounds,
          chartRect,
        );
        final distance = (canvasPos - localPosition).distance;
        if (distance < minDistance && distance <= 32.0) {
          minDistance = distance;
          closest = CarbonHoveredLinePoint(
            series: s.originalSeries,
            point: rp.originalPoint,
            renderedY: rp.renderY,
            seriesColor: color,
            canvasPosition: canvasPos,
            pointIndex: pIdx,
          );
        }
      }
    }

    if (closest != _hoveredPoint) {
      setState(() => _hoveredPoint = closest);
    }
  }

  void _onExit() {
    if (_hoveredPoint != null) {
      setState(() => _hoveredPoint = null);
    }
  }

  void _onTap() {
    if (_hoveredPoint != null) {
      widget.onPointTap?.call(_hoveredPoint!.series, _hoveredPoint!.point);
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
                            painter: CarbonLineChartPainter(
                              variant: widget.variant,
                              visibleSeries: _visibleSeries,
                              filledArea: widget.filledArea,
                              areaOpacity: widget.areaOpacity,
                              xAxisLabel: widget.xAxisLabel,
                              xAxisLabels: widget.xAxisLabels,
                              yAxisLabel: widget.yAxisLabel,
                              showGridLines: widget.showGridLines,
                              showAxes: widget.showAxes,
                              showDataPoints: widget.showDataPoints,
                              curveSmooth: widget.curveSmooth,
                              chartTokens: chartTokens,
                              colorScheme: colors,
                              palette: palette,
                              hoveredPoint: _hoveredPoint,
                            ),
                          ),
                          if (_hoveredPoint != null)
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
    final hp = _hoveredPoint!;
    final pos = hp.canvasPosition;
    const tooltipWidth = 150.0;
    const tooltipHeight = 68.0;

    double left = pos.dx - (tooltipWidth / 2);
    double top = pos.dy - tooltipHeight - 12;

    if (left < 8) left = 8;
    if (left + tooltipWidth > canvasSize.width - 8) {
      left = canvasSize.width - tooltipWidth - 8;
    }
    if (top < 0) top = pos.dy + 14;

    final xLabel =
        hp.point.label ??
        (widget.xAxisLabels.length > hp.pointIndex
            ? widget.xAxisLabels[hp.pointIndex]
            : CarbonChartUtils.formatValue(hp.point.x));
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
                  color: hp.seriesColor,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  hp.series.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.typographyTokens.typeLabelStrongMedium(context).copyWith(color: tooltipStyle.color)
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text('X: $xLabel', style: tooltipStyle),
          Text(
            'Y: ${CarbonChartUtils.formatValue(hp.point.y)}',
            style: theme.typographyTokens.typeLabelStrongMedium(context).copyWith(color: tooltipStyle.color)
          ),
          if (widget.variant == CarbonLineChartVariant.stacked)
            Text(
              'Cumulative: ${CarbonChartUtils.formatValue(hp.renderedY)}',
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
