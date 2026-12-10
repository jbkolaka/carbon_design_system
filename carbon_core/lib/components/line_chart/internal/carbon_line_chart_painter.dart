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

/// @nodoc
library;

import 'dart:math' as math;

import 'package:carbon_core/components/line_chart/carbon_line_chart.dart';
import 'package:carbon_core/components/utilities/chart_utils.dart';
import 'package:carbon_theme_contract/theme/scheme/color/carbon_color_scheme.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_chart_tokens.dart';
import 'package:carbon_global_raw_tokens/dimension_raw_tokens.dart';
import 'package:material_ui/material_ui.dart';

/// Layout constants for [CarbonLineChart].
abstract final class CarbonLineChartLayout {
  static const double yAxisGutter = 48.0;
  static const double xAxisGutter = 24.0;
  static const double lineWidth = 2.0;
  static const double pointRadius = 4.0;
  static const int gridLineCount = 4;
}

class CarbonHoveredLinePoint {
  const CarbonHoveredLinePoint({
    required this.series,
    required this.point,
    required this.renderedY,
    required this.seriesColor,
    required this.canvasPosition,
    required this.pointIndex,
  });

  final CarbonLineChartSeries series;
  final CarbonLineChartPoint point;
  final double renderedY;
  final Color seriesColor;
  final Offset canvasPosition;
  final int pointIndex;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CarbonHoveredLinePoint &&
          runtimeType == other.runtimeType &&
          series.name == other.series.name &&
          point.x == other.point.x &&
          point.y == other.point.y &&
          pointIndex == other.pointIndex;

  @override
  int get hashCode => Object.hash(series.name, point.x, point.y, pointIndex);
}

class CarbonProcessedLinePoint {
  const CarbonProcessedLinePoint({
    required this.x,
    required this.baselineY,
    required this.renderY,
    required this.originalPoint,
  });

  final double x;
  final double baselineY;
  final double renderY;
  final CarbonLineChartPoint originalPoint;
}

class CarbonProcessedLineSeries {
  const CarbonProcessedLineSeries({
    required this.originalSeries,
    required this.renderPoints,
  });

  final CarbonLineChartSeries originalSeries;
  final List<CarbonProcessedLinePoint> renderPoints;
}

List<CarbonProcessedLineSeries> processLineSeries(
  List<CarbonLineChartSeries> seriesList,
  CarbonLineChartVariant variant,
) {
  if (seriesList.isEmpty) return const [];

  if (variant != CarbonLineChartVariant.stacked) {
    return seriesList.map((s) {
      final sortedPoints = List<CarbonLineChartPoint>.from(s.points)
        ..sort((a, b) => a.x.compareTo(b.x));
      return CarbonProcessedLineSeries(
        originalSeries: s,
        renderPoints: sortedPoints
            .map(
              (p) => CarbonProcessedLinePoint(
                x: p.x,
                baselineY: 0.0,
                renderY: p.y,
                originalPoint: p,
              ),
            )
            .toList(),
      );
    }).toList();
  }

  final uniqueX = <double>{};
  for (final s in seriesList) {
    for (final p in s.points) {
      uniqueX.add(p.x);
    }
  }
  final sortedX = uniqueX.toList()..sort();

  final cumulativeY = {for (final x in sortedX) x: 0.0};
  final result = <CarbonProcessedLineSeries>[];

  for (final s in seriesList) {
    final pointMap = {for (final p in s.points) p.x: p};
    final renderPoints = <CarbonProcessedLinePoint>[];

    for (final x in sortedX) {
      final origPoint = pointMap[x] ?? CarbonLineChartPoint(x: x, y: 0.0);
      final prevCum = cumulativeY[x]!;
      final nextCum = prevCum + origPoint.y;
      cumulativeY[x] = nextCum;

      renderPoints.add(
        CarbonProcessedLinePoint(
          x: x,
          baselineY: prevCum,
          renderY: nextCum,
          originalPoint: origPoint,
        ),
      );
    }

    result.add(
      CarbonProcessedLineSeries(originalSeries: s, renderPoints: renderPoints),
    );
  }

  return result;
}

class CarbonLineChartBounds {
  const CarbonLineChartBounds({
    required this.minX,
    required this.maxX,
    required this.minY,
    required this.maxY,
  });

  final double minX;
  final double maxX;
  final double minY;
  final double maxY;
}

CarbonLineChartBounds? calculateLineBounds(
  List<CarbonProcessedLineSeries> series,
) {
  if (series.isEmpty) return null;

  double? minX;
  double? maxX;
  double? minY;
  double? maxY;

  for (final s in series) {
    for (final p in s.renderPoints) {
      minX = minX == null ? p.x : math.min(minX, p.x);
      maxX = maxX == null ? p.x : math.max(maxX, p.x);
      minY = minY == null ? p.renderY : math.min(minY, p.renderY);
      minY = math.min(minY, p.baselineY);
      maxY = maxY == null ? p.renderY : math.max(maxY, p.renderY);
    }
  }

  if (minX == null || maxX == null || minY == null || maxY == null) {
    return null;
  }

  if (minY >= 0) minY = 0;
  if (minX == maxX) {
    minX -= 1;
    maxX += 1;
  }
  if (minY == maxY) {
    maxY = minY + 10;
  }

  final ySpan = maxY - minY;
  maxY += ySpan * 0.08;

  return CarbonLineChartBounds(minX: minX, maxX: maxX, minY: minY, maxY: maxY);
}

Rect calculateLineChartRect(Size size) {
  const topPadding = 16.0;
  const rightPadding = 16.0;
  return Rect.fromLTRB(
    CarbonLineChartLayout.yAxisGutter,
    topPadding,
    math.max(CarbonLineChartLayout.yAxisGutter + 20, size.width - rightPadding),
    math.max(topPadding + 20, size.height - CarbonLineChartLayout.xAxisGutter),
  );
}

Offset linePointToCanvas(
  double x,
  double y,
  CarbonLineChartBounds bounds,
  Rect chartRect,
) {
  final dx =
      chartRect.left +
      ((x - bounds.minX) / (bounds.maxX - bounds.minX)) * chartRect.width;
  final dy =
      chartRect.bottom -
      ((y - bounds.minY) / (bounds.maxY - bounds.minY)) * chartRect.height;
  return Offset(dx, dy);
}

class CarbonLineChartPainter extends CustomPainter {
  const CarbonLineChartPainter({
    required this.variant,
    required this.visibleSeries,
    required this.filledArea,
    required this.areaOpacity,
    required this.xAxisLabel,
    required this.xAxisLabels,
    required this.yAxisLabel,
    required this.showGridLines,
    required this.showAxes,
    required this.showDataPoints,
    required this.curveSmooth,
    required this.chartTokens,
    required this.colorScheme,
    required this.palette,
    required this.hoveredPoint,
  });

  final CarbonLineChartVariant variant;
  final List<CarbonLineChartSeries> visibleSeries;
  final bool filledArea;
  final double areaOpacity;
  final String? xAxisLabel;
  final List<String> xAxisLabels;
  final String? yAxisLabel;
  final bool showGridLines;
  final bool showAxes;
  final bool showDataPoints;
  final bool curveSmooth;
  final CarbonChartTokens chartTokens;
  final CarbonColorScheme colorScheme;
  final List<Color> palette;
  final CarbonHoveredLinePoint? hoveredPoint;

  @override
  void paint(Canvas canvas, Size size) {
    final chartRect = calculateLineChartRect(size);
    final processed = processLineSeries(visibleSeries, variant);
    final bounds = calculateLineBounds(processed);

    if (bounds == null) {
      CarbonChartUtils.paintEmptyState(
        canvas,
        chartRect,
        'No data to display',
        colorScheme.contentMuted,
      );
      return;
    }

    if (showGridLines) {
      _paintYAxisAndGrid(canvas, chartRect, bounds);
    }
    if (showAxes) {
      _paintAxes(canvas, chartRect, bounds);
    }

    if (yAxisLabel != null && yAxisLabel!.isNotEmpty) {
      CarbonChartUtils.paintYAxisTitle(
        canvas,
        chartRect,
        yAxisLabel!,
        chartTokens.colorLabel,
      );
    }
    if (xAxisLabel != null && xAxisLabel!.isNotEmpty) {
      CarbonChartUtils.paintXAxisTitle(
        canvas,
        chartRect,
        xAxisLabel!,
        chartTokens.colorLabel,
      );
    }

    final shouldFill = filledArea || variant == CarbonLineChartVariant.stacked;
    if (shouldFill) {
      for (int sIdx = 0; sIdx < processed.length; sIdx++) {
        final s = processed[sIdx];
        if (s.renderPoints.isEmpty) continue;
        final color = s.originalSeries.color ?? palette[sIdx % palette.length];
        _paintSeriesArea(canvas, chartRect, bounds, s, color);
      }
    }

    for (int sIdx = 0; sIdx < processed.length; sIdx++) {
      final s = processed[sIdx];
      if (s.renderPoints.isEmpty) continue;
      final color = s.originalSeries.color ?? palette[sIdx % palette.length];
      _paintSeriesLine(canvas, chartRect, bounds, s, color);
    }

    if (showDataPoints) {
      for (int sIdx = 0; sIdx < processed.length; sIdx++) {
        final s = processed[sIdx];
        final color = s.originalSeries.color ?? palette[sIdx % palette.length];
        _paintSeriesPoints(canvas, chartRect, bounds, s, color);
      }
    }

    if (hoveredPoint != null) {
      _paintHoverHighlight(canvas, chartRect);
    }
  }

  void _paintYAxisAndGrid(
    Canvas canvas,
    Rect chartRect,
    CarbonLineChartBounds bounds,
  ) {
    final gridPaint = Paint()
      ..color = chartTokens.colorGridLine
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    const gridCount = CarbonLineChartLayout.gridLineCount;
    final labelStyle = TextStyle(
      color: chartTokens.colorLabel,
      fontSize:
          DimensionRawTokens.dimension150 -
          DimensionRawTokens.dimensionOutOfSystem25,
      fontWeight: FontWeight.w400,
    );

    for (int i = 0; i <= gridCount; i++) {
      final t = i / gridCount;
      final yPos = chartRect.bottom - (t * chartRect.height);
      final value = bounds.minY + (t * (bounds.maxY - bounds.minY));

      canvas.drawLine(
        Offset(chartRect.left, yPos),
        Offset(chartRect.right, yPos),
        gridPaint,
      );

      final tp = TextPainter(
        text: TextSpan(
          text: CarbonChartUtils.formatValue(value),
          style: labelStyle,
        ),
        textDirection: TextDirection.ltr,
        textAlign: TextAlign.right,
      )..layout();
      tp.paint(
        canvas,
        Offset(chartRect.left - tp.width - 8, yPos - (tp.height / 2)),
      );
    }
  }

  void _paintAxes(Canvas canvas, Rect chartRect, CarbonLineChartBounds bounds) {
    final axisPaint = Paint()
      ..color = chartTokens.colorAxis
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    canvas.drawLine(
      Offset(chartRect.left, chartRect.bottom),
      Offset(chartRect.right, chartRect.bottom),
      axisPaint,
    );
    canvas.drawLine(
      Offset(chartRect.left, chartRect.top),
      Offset(chartRect.left, chartRect.bottom),
      axisPaint,
    );

    final labelStyle = TextStyle(
      color: chartTokens.colorLabel,
      fontSize:
          DimensionRawTokens.dimension150 -
          DimensionRawTokens.dimensionOutOfSystem25,
      fontWeight: FontWeight.w400,
    );

    if (xAxisLabels.isNotEmpty) {
      final labelCount = xAxisLabels.length;
      for (int i = 0; i < labelCount; i++) {
        final t = labelCount > 1 ? i / (labelCount - 1) : 0.5;
        final xPos = chartRect.left + (t * chartRect.width);
        final tp = TextPainter(
          text: TextSpan(text: xAxisLabels[i], style: labelStyle),
          textDirection: TextDirection.ltr,
          textAlign: TextAlign.center,
        )..layout();
        tp.paint(canvas, Offset(xPos - (tp.width / 2), chartRect.bottom + 6));
      }
    } else {
      const xTickCount = 4;
      for (int i = 0; i <= xTickCount; i++) {
        final t = i / xTickCount;
        final xPos = chartRect.left + (t * chartRect.width);
        final val = bounds.minX + (t * (bounds.maxX - bounds.minX));
        final tp = TextPainter(
          text: TextSpan(
            text: CarbonChartUtils.formatValue(val),
            style: labelStyle,
          ),
          textDirection: TextDirection.ltr,
          textAlign: TextAlign.center,
        )..layout();
        tp.paint(canvas, Offset(xPos - (tp.width / 2), chartRect.bottom + 6));
      }
    }
  }

  void _paintSeriesArea(
    Canvas canvas,
    Rect chartRect,
    CarbonLineChartBounds bounds,
    CarbonProcessedLineSeries series,
    Color color,
  ) {
    final fillPaint = Paint()
      ..color = color.withValues(alpha: areaOpacity)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final topOffsets = series.renderPoints
        .map((p) => linePointToCanvas(p.x, p.renderY, bounds, chartRect))
        .toList();
    final bottomOffsets = series.renderPoints
        .map((p) => linePointToCanvas(p.x, p.baselineY, bounds, chartRect))
        .toList();

    final path = Path();
    if (curveSmooth && topOffsets.length > 2) {
      _buildSmoothCurve(path, topOffsets);
      for (int i = bottomOffsets.length - 1; i >= 0; i--) {
        path.lineTo(bottomOffsets[i].dx, bottomOffsets[i].dy);
      }
    } else {
      path.moveTo(topOffsets.first.dx, topOffsets.first.dy);
      for (int i = 1; i < topOffsets.length; i++) {
        path.lineTo(topOffsets[i].dx, topOffsets[i].dy);
      }
      for (int i = bottomOffsets.length - 1; i >= 0; i--) {
        path.lineTo(bottomOffsets[i].dx, bottomOffsets[i].dy);
      }
    }
    path.close();

    canvas.drawPath(path, fillPaint);
  }

  void _paintSeriesLine(
    Canvas canvas,
    Rect chartRect,
    CarbonLineChartBounds bounds,
    CarbonProcessedLineSeries series,
    Color color,
  ) {
    final linePaint = Paint()
      ..color = color
      ..strokeWidth = CarbonLineChartLayout.lineWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final offsets = series.renderPoints
        .map((p) => linePointToCanvas(p.x, p.renderY, bounds, chartRect))
        .toList();

    final path = Path();
    if (curveSmooth && offsets.length > 2) {
      _buildSmoothCurve(path, offsets);
    } else {
      for (int i = 0; i < offsets.length; i++) {
        if (i == 0) {
          path.moveTo(offsets[i].dx, offsets[i].dy);
        } else {
          path.lineTo(offsets[i].dx, offsets[i].dy);
        }
      }
    }

    canvas.drawPath(path, linePaint);
  }

  void _buildSmoothCurve(Path path, List<Offset> points) {
    path.moveTo(points.first.dx, points.first.dy);
    for (int i = 0; i < points.length - 1; i++) {
      final p0 = i > 0 ? points[i - 1] : points[i];
      final p1 = points[i];
      final p2 = points[i + 1];
      final p3 = i < points.length - 2 ? points[i + 2] : p2;

      final cp1 = Offset(
        p1.dx + (p2.dx - p0.dx) / 6,
        p1.dy + (p2.dy - p0.dy) / 6,
      );
      final cp2 = Offset(
        p2.dx - (p3.dx - p1.dx) / 6,
        p2.dy - (p3.dy - p1.dy) / 6,
      );

      path.cubicTo(cp1.dx, cp1.dy, cp2.dx, cp2.dy, p2.dx, p2.dy);
    }
  }

  void _paintSeriesPoints(
    Canvas canvas,
    Rect chartRect,
    CarbonLineChartBounds bounds,
    CarbonProcessedLineSeries series,
    Color color,
  ) {
    final fillPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final borderPaint = Paint()
      ..color = chartTokens.colorBg
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke
      ..isAntiAlias = true;

    for (final p in series.renderPoints) {
      final pos = linePointToCanvas(p.x, p.renderY, bounds, chartRect);
      canvas.drawCircle(pos, CarbonLineChartLayout.pointRadius, fillPaint);
      canvas.drawCircle(pos, CarbonLineChartLayout.pointRadius, borderPaint);
    }
  }

  void _paintHoverHighlight(Canvas canvas, Rect chartRect) {
    final hp = hoveredPoint!;
    final pos = hp.canvasPosition;

    final guidePaint = Paint()
      ..color = colorScheme.borderInteractive.withValues(alpha: 0.40)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    canvas.drawLine(
      Offset(pos.dx, chartRect.top),
      Offset(pos.dx, chartRect.bottom),
      guidePaint,
    );

    final haloPaint = Paint()
      ..color = hp.seriesColor.withValues(alpha: 0.20)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(pos, CarbonLineChartLayout.pointRadius + 4.0, haloPaint);

    final activePaint = Paint()
      ..color = hp.seriesColor
      ..style = PaintingStyle.fill;
    final ringPaint = Paint()
      ..color = chartTokens.colorBg
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;

    canvas.drawCircle(
      pos,
      CarbonLineChartLayout.pointRadius + 1.5,
      activePaint,
    );
    canvas.drawCircle(pos, CarbonLineChartLayout.pointRadius + 1.5, ringPaint);
  }

  @override
  bool shouldRepaint(covariant CarbonLineChartPainter oldDelegate) {
    return oldDelegate.variant != variant ||
        oldDelegate.visibleSeries != visibleSeries ||
        oldDelegate.chartTokens != chartTokens ||
        oldDelegate.palette != palette ||
        oldDelegate.hoveredPoint != hoveredPoint;
  }
}
