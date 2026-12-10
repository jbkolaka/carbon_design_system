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

import 'package:carbon_core/components/bubble_chart/carbon_bubble_chart.dart';
import 'package:carbon_core/components/utilities/chart_utils.dart';
import 'package:carbon_theme_contract/theme/scheme/color/carbon_color_scheme.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_chart_tokens.dart';
import 'package:carbon_global_raw_tokens/dimension_raw_tokens.dart';
import 'package:material_ui/material_ui.dart';

/// Layout constants for [CarbonBubbleChart].
abstract final class CarbonBubbleChartLayout {
  static const double yAxisGutter = 48.0;
  static const double xAxisGutter = 24.0;
  static const double bubbleStrokeWidth = 2.0;
  static const double bubbleActiveStrokeWidth = 2.5;
  static const int horizontalGridLineCount = 4;
  static const int verticalGridLineCount = 4;
}

class CarbonHoveredBubble {
  const CarbonHoveredBubble({
    required this.series,
    required this.point,
    required this.seriesColor,
    required this.canvasPosition,
    required this.radius,
    required this.pointIndex,
  });

  final CarbonBubbleChartSeries series;
  final CarbonBubbleChartPoint point;
  final Color seriesColor;
  final Offset canvasPosition;
  final double radius;
  final int pointIndex;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CarbonHoveredBubble &&
          runtimeType == other.runtimeType &&
          series.name == other.series.name &&
          point.x == other.point.x &&
          point.y == other.point.y &&
          point.value == other.point.value &&
          pointIndex == other.pointIndex;

  @override
  int get hashCode =>
      Object.hash(series.name, point.x, point.y, point.value, pointIndex);
}

class CarbonBubbleBounds {
  const CarbonBubbleBounds({
    required this.minX,
    required this.maxX,
    required this.minY,
    required this.maxY,
    required this.minValue,
    required this.maxValue,
  });

  final double minX;
  final double maxX;
  final double minY;
  final double maxY;
  final double minValue;
  final double maxValue;
}

CarbonBubbleBounds? calculateBubbleBounds(
  List<CarbonBubbleChartSeries> seriesList,
) {
  if (seriesList.isEmpty) return null;

  double? minX;
  double? maxX;
  double? minY;
  double? maxY;
  double? minVal;
  double? maxVal;

  for (final s in seriesList) {
    for (final p in s.points) {
      minX = minX == null ? p.x : math.min(minX, p.x);
      maxX = maxX == null ? p.x : math.max(maxX, p.x);
      minY = minY == null ? p.y : math.min(minY, p.y);
      maxY = maxY == null ? p.y : math.max(maxY, p.y);
      minVal = minVal == null ? p.value : math.min(minVal, p.value);
      maxVal = maxVal == null ? p.value : math.max(maxVal, p.value);
    }
  }

  if (minX == null ||
      maxX == null ||
      minY == null ||
      maxY == null ||
      minVal == null ||
      maxVal == null) {
    return null;
  }

  if (minX == maxX) {
    minX -= 1;
    maxX += 1;
  } else {
    final span = maxX - minX;
    minX -= span * 0.08;
    maxX += span * 0.08;
  }

  if (minY >= 0) {
    minY = 0;
  } else {
    final span = maxY - minY;
    minY -= span * 0.08;
  }

  if (minY == maxY) {
    maxY = minY + 10;
  } else {
    final span = maxY - minY;
    maxY += span * 0.10;
  }

  return CarbonBubbleBounds(
    minX: minX,
    maxX: maxX,
    minY: minY,
    maxY: maxY,
    minValue: minVal,
    maxValue: maxVal,
  );
}

Rect calculateBubbleChartRect(Size size) {
  const topPadding = 20.0;
  const rightPadding = 20.0;
  return Rect.fromLTRB(
    CarbonBubbleChartLayout.yAxisGutter,
    topPadding,
    math.max(
      CarbonBubbleChartLayout.yAxisGutter + 20,
      size.width - rightPadding,
    ),
    math.max(
      topPadding + 20,
      size.height - CarbonBubbleChartLayout.xAxisGutter,
    ),
  );
}

Offset bubblePointToCanvas(
  CarbonBubbleChartPoint p,
  CarbonBubbleBounds bounds,
  Rect chartRect,
) {
  final dx =
      chartRect.left +
      ((p.x - bounds.minX) / (bounds.maxX - bounds.minX)) * chartRect.width;
  final dy =
      chartRect.bottom -
      ((p.y - bounds.minY) / (bounds.maxY - bounds.minY)) * chartRect.height;
  return Offset(dx, dy);
}

double calculateBubbleRadius(
  double value,
  double minValue,
  double maxValue,
  double minRadius,
  double maxRadius,
) {
  if (maxValue <= minValue) {
    return (minRadius + maxRadius) / 2;
  }
  final normalized = math.sqrt(
    math.max(0.0, value - minValue) / (maxValue - minValue),
  );
  return minRadius + normalized * (maxRadius - minRadius);
}

class _BubbleDrawable {
  const _BubbleDrawable({
    required this.center,
    required this.radius,
    required this.color,
    required this.point,
    required this.series,
  });

  final Offset center;
  final double radius;
  final Color color;
  final CarbonBubbleChartPoint point;
  final CarbonBubbleChartSeries series;
}

class CarbonBubbleChartPainter extends CustomPainter {
  const CarbonBubbleChartPainter({
    required this.visibleSeries,
    required this.xAxisLabels,
    required this.xAxisLabel,
    required this.yAxisLabel,
    required this.showGridLines,
    required this.showAxes,
    required this.minRadius,
    required this.maxRadius,
    required this.bubbleOpacity,
    required this.chartTokens,
    required this.colorScheme,
    required this.palette,
    required this.hoveredBubble,
  });

  final List<CarbonBubbleChartSeries> visibleSeries;
  final List<String> xAxisLabels;
  final String? xAxisLabel;
  final String? yAxisLabel;
  final bool showGridLines;
  final bool showAxes;
  final double minRadius;
  final double maxRadius;
  final double bubbleOpacity;
  final CarbonChartTokens chartTokens;
  final CarbonColorScheme colorScheme;
  final List<Color> palette;
  final CarbonHoveredBubble? hoveredBubble;

  @override
  void paint(Canvas canvas, Size size) {
    final chartRect = calculateBubbleChartRect(size);
    final bounds = calculateBubbleBounds(visibleSeries);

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
      _paintGrid(canvas, chartRect);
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

    final drawables = <_BubbleDrawable>[];
    for (int sIdx = 0; sIdx < visibleSeries.length; sIdx++) {
      final s = visibleSeries[sIdx];
      final color = s.color ?? palette[sIdx % palette.length];
      for (final p in s.points) {
        drawables.add(
          _BubbleDrawable(
            center: bubblePointToCanvas(p, bounds, chartRect),
            radius: calculateBubbleRadius(
              p.value,
              bounds.minValue,
              bounds.maxValue,
              minRadius,
              maxRadius,
            ),
            color: color,
            point: p,
            series: s,
          ),
        );
      }
    }

    drawables.sort((a, b) => b.radius.compareTo(a.radius));
    for (final b in drawables) {
      _paintBubble(canvas, b);
    }

    if (hoveredBubble != null) {
      _paintHoverGuidelineAndHalo(canvas, chartRect);
    }
  }

  void _paintGrid(Canvas canvas, Rect chartRect) {
    final gridPaint = Paint()
      ..color = chartTokens.colorGridLine
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    const hCount = CarbonBubbleChartLayout.horizontalGridLineCount;
    for (int i = 0; i <= hCount; i++) {
      final yPos = chartRect.bottom - ((i / hCount) * chartRect.height);
      canvas.drawLine(
        Offset(chartRect.left, yPos),
        Offset(chartRect.right, yPos),
        gridPaint,
      );
    }

    const vCount = CarbonBubbleChartLayout.verticalGridLineCount;
    for (int i = 0; i <= vCount; i++) {
      final xPos = chartRect.left + ((i / vCount) * chartRect.width);
      canvas.drawLine(
        Offset(xPos, chartRect.top),
        Offset(xPos, chartRect.bottom),
        gridPaint,
      );
    }
  }

  void _paintAxes(Canvas canvas, Rect chartRect, CarbonBubbleBounds bounds) {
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

    const hCount = CarbonBubbleChartLayout.horizontalGridLineCount;
    for (int i = 0; i <= hCount; i++) {
      final t = i / hCount;
      final yPos = chartRect.bottom - (t * chartRect.height);
      final value = bounds.minY + (t * (bounds.maxY - bounds.minY));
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

    if (xAxisLabels.isNotEmpty) {
      final count = xAxisLabels.length;
      for (int i = 0; i < count; i++) {
        final t = count > 1 ? i / (count - 1) : 0.5;
        final xPos = chartRect.left + (t * chartRect.width);
        final tp = TextPainter(
          text: TextSpan(text: xAxisLabels[i], style: labelStyle),
          textDirection: TextDirection.ltr,
          textAlign: TextAlign.center,
        )..layout();
        tp.paint(canvas, Offset(xPos - (tp.width / 2), chartRect.bottom + 6));
      }
    } else {
      const vCount = CarbonBubbleChartLayout.verticalGridLineCount;
      for (int i = 0; i <= vCount; i++) {
        final t = i / vCount;
        final xPos = chartRect.left + (t * chartRect.width);
        final value = bounds.minX + (t * (bounds.maxX - bounds.minX));
        final tp = TextPainter(
          text: TextSpan(
            text: CarbonChartUtils.formatValue(value),
            style: labelStyle,
          ),
          textDirection: TextDirection.ltr,
          textAlign: TextAlign.center,
        )..layout();
        tp.paint(canvas, Offset(xPos - (tp.width / 2), chartRect.bottom + 6));
      }
    }
  }

  void _paintBubble(Canvas canvas, _BubbleDrawable b) {
    final isHovered =
        hoveredBubble != null &&
        hoveredBubble!.series.name == b.series.name &&
        hoveredBubble!.point.x == b.point.x &&
        hoveredBubble!.point.y == b.point.y;

    final fillPaint = Paint()
      ..color = b.color.withValues(
        alpha: isHovered ? math.min(1.0, bubbleOpacity + 0.2) : bubbleOpacity,
      )
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final strokePaint = Paint()
      ..color = b.color
      ..strokeWidth = isHovered
          ? CarbonBubbleChartLayout.bubbleActiveStrokeWidth
          : CarbonBubbleChartLayout.bubbleStrokeWidth
      ..style = PaintingStyle.stroke
      ..isAntiAlias = true;

    canvas.drawCircle(b.center, b.radius, fillPaint);
    canvas.drawCircle(b.center, b.radius, strokePaint);
  }

  void _paintHoverGuidelineAndHalo(Canvas canvas, Rect chartRect) {
    final hb = hoveredBubble!;
    final pos = hb.canvasPosition;

    final guidePaint = Paint()
      ..color = colorScheme.borderInteractive.withValues(alpha: 0.40)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    canvas.drawLine(
      Offset(pos.dx, chartRect.top),
      Offset(pos.dx, chartRect.bottom),
      guidePaint,
    );
    canvas.drawLine(
      Offset(chartRect.left, pos.dy),
      Offset(chartRect.right, pos.dy),
      guidePaint,
    );

    final haloPaint = Paint()
      ..color = hb.seriesColor.withValues(alpha: 0.18)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(pos, hb.radius + 6.0, haloPaint);

    final ringPaint = Paint()
      ..color = chartTokens.colorBg
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;
    canvas.drawCircle(pos, hb.radius + 1.5, ringPaint);
  }

  @override
  bool shouldRepaint(covariant CarbonBubbleChartPainter oldDelegate) {
    return oldDelegate.visibleSeries != visibleSeries ||
        oldDelegate.xAxisLabels != xAxisLabels ||
        oldDelegate.chartTokens != chartTokens ||
        oldDelegate.palette != palette ||
        oldDelegate.hoveredBubble != hoveredBubble;
  }
}
