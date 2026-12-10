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

import 'package:carbon_core/components/bar_chart/carbon_bar_chart.dart';
import 'package:carbon_core/components/utilities/chart_utils.dart';
import 'package:carbon_theme_contract/theme/scheme/color/carbon_color_scheme.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_chart_tokens.dart';
import 'package:carbon_global_raw_tokens/dimension_raw_tokens.dart';
import 'package:material_ui/material_ui.dart';

/// Layout constants for [CarbonBarChart].
abstract final class CarbonBarChartLayout {
  static const double yAxisGutter = 48.0;
  static const double xAxisGutter = 24.0;
  static const int gridLineCount = 4;
  static const double groupPaddingRatio = 0.24;
  static const double barPadding = 2.0;
  static const double maxBarThickness = 48.0;
  static const double minBarThickness = 4.0;
}

/// Pre-computed bar geometry for painting and hit-testing.
class CarbonBoundBar {
  const CarbonBoundBar({
    required this.rect,
    required this.color,
    required this.series,
    required this.item,
  });

  final Rect rect;
  final Color color;
  final CarbonBarChartSeries series;
  final CarbonBarChartItem item;
}

/// Active hovered bar metadata.
class CarbonHoveredBar {
  const CarbonHoveredBar({
    required this.series,
    required this.item,
    required this.seriesColor,
    required this.barRect,
  });

  final CarbonBarChartSeries series;
  final CarbonBarChartItem item;
  final Color seriesColor;
  final Rect barRect;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CarbonHoveredBar &&
          runtimeType == other.runtimeType &&
          series.name == other.series.name &&
          item.category == other.item.category &&
          item.value == other.item.value &&
          barRect == other.barRect;

  @override
  int get hashCode =>
      Object.hash(series.name, item.category, item.value, barRect);
}

class CarbonBarNumericBounds {
  const CarbonBarNumericBounds({required this.minVal, required this.maxVal});

  final double minVal;
  final double maxVal;
}

CarbonBarNumericBounds calculateBarValueBounds(
  List<CarbonBarChartSeries> seriesList,
  List<String> categories,
  CarbonBarChartVariant variant,
) {
  if (seriesList.isEmpty || categories.isEmpty) {
    return const CarbonBarNumericBounds(minVal: 0, maxVal: 10);
  }

  double minVal = 0.0;
  double maxVal = 0.0;

  if (variant == CarbonBarChartVariant.stacked) {
    for (final cat in categories) {
      double posSum = 0.0;
      double negSum = 0.0;
      for (final s in seriesList) {
        for (final item in s.items) {
          if (item.category == cat) {
            if (item.value >= 0) {
              posSum += item.value;
            } else {
              negSum += item.value;
            }
          }
        }
      }
      maxVal = math.max(maxVal, posSum);
      minVal = math.min(minVal, negSum);
    }
  } else {
    for (final s in seriesList) {
      for (final item in s.items) {
        maxVal = math.max(maxVal, item.value);
        minVal = math.min(minVal, item.value);
      }
    }
  }

  if (minVal >= 0) {
    minVal = 0;
  }
  if (maxVal == minVal) {
    maxVal = minVal + 10;
  }

  final span = maxVal - minVal;
  maxVal += span * 0.08;

  return CarbonBarNumericBounds(minVal: minVal, maxVal: maxVal);
}

Rect calculateBarChartRect(
  Size size,
  CarbonBarChartOrientation orientation,
  List<String> categories,
) {
  const topPadding = 20.0;
  const rightPadding = 20.0;

  double leftGutter = CarbonBarChartLayout.yAxisGutter;
  if (orientation == CarbonBarChartOrientation.horizontal &&
      categories.isNotEmpty) {
    leftGutter = math.max(leftGutter, 70.0);
  }

  return Rect.fromLTRB(
    leftGutter,
    topPadding,
    math.max(leftGutter + 20, size.width - rightPadding),
    math.max(topPadding + 20, size.height - CarbonBarChartLayout.xAxisGutter),
  );
}

List<CarbonBoundBar> computeBars({
  required CarbonBarChartVariant variant,
  required CarbonBarChartOrientation orientation,
  required List<CarbonBarChartSeries> visibleSeries,
  required List<String> categories,
  required Rect chartRect,
  required List<Color> palette,
}) {
  if (visibleSeries.isEmpty || categories.isEmpty) return const [];

  final bounds = calculateBarValueBounds(visibleSeries, categories, variant);
  final isVertical = orientation == CarbonBarChartOrientation.vertical;
  final bars = <CarbonBoundBar>[];

  if (isVertical) {
    final slotWidth = chartRect.width / categories.length;
    final groupWidth =
        slotWidth * (1.0 - CarbonBarChartLayout.groupPaddingRatio);
    final baselineY =
        chartRect.bottom -
        ((0 - bounds.minVal) / (bounds.maxVal - bounds.minVal)) *
            chartRect.height;

    for (int cIdx = 0; cIdx < categories.length; cIdx++) {
      final category = categories[cIdx];
      final slotLeft = chartRect.left + (cIdx * slotWidth);
      final groupLeft = slotLeft + (slotWidth - groupWidth) / 2;

      if (variant == CarbonBarChartVariant.stacked) {
        final barWidth = groupWidth.clamp(
          CarbonBarChartLayout.minBarThickness,
          CarbonBarChartLayout.maxBarThickness,
        );
        final barLeft = groupLeft + (groupWidth - barWidth) / 2;

        double currentPositiveY = baselineY;
        double currentNegativeY = baselineY;

        for (int sIdx = 0; sIdx < visibleSeries.length; sIdx++) {
          final s = visibleSeries[sIdx];
          final color = s.color ?? palette[sIdx % palette.length];
          final item = s.items.firstWhere(
            (it) => it.category == category,
            orElse: () => CarbonBarChartItem(category: category, value: 0),
          );

          if (item.value == 0) continue;

          final valHeight =
              (item.value.abs() / (bounds.maxVal - bounds.minVal)) *
              chartRect.height;

          Rect rect;
          if (item.value > 0) {
            rect = Rect.fromLTRB(
              barLeft,
              currentPositiveY - valHeight,
              barLeft + barWidth,
              currentPositiveY,
            );
            currentPositiveY -= valHeight;
          } else {
            rect = Rect.fromLTRB(
              barLeft,
              currentNegativeY,
              barLeft + barWidth,
              currentNegativeY + valHeight,
            );
            currentNegativeY += valHeight;
          }

          bars.add(
            CarbonBoundBar(rect: rect, color: color, series: s, item: item),
          );
        }
      } else {
        final barCount = visibleSeries.length;
        final totalPadding = (barCount - 1) * CarbonBarChartLayout.barPadding;
        final rawBarWidth = (groupWidth - totalPadding) / barCount;
        final barWidth = rawBarWidth.clamp(
          CarbonBarChartLayout.minBarThickness,
          CarbonBarChartLayout.maxBarThickness,
        );

        for (int sIdx = 0; sIdx < barCount; sIdx++) {
          final s = visibleSeries[sIdx];
          final color = s.color ?? palette[sIdx % palette.length];
          final item = s.items.firstWhere(
            (it) => it.category == category,
            orElse: () => CarbonBarChartItem(category: category, value: 0),
          );

          final barLeft =
              groupLeft + sIdx * (barWidth + CarbonBarChartLayout.barPadding);
          final valY =
              chartRect.bottom -
              ((item.value - bounds.minVal) / (bounds.maxVal - bounds.minVal)) *
                  chartRect.height;

          final rect = Rect.fromLTRB(
            barLeft,
            math.min(baselineY, valY),
            barLeft + barWidth,
            math.max(baselineY, valY),
          );

          bars.add(
            CarbonBoundBar(rect: rect, color: color, series: s, item: item),
          );
        }
      }
    }
  } else {
    final slotHeight = chartRect.height / categories.length;
    final groupHeight =
        slotHeight * (1.0 - CarbonBarChartLayout.groupPaddingRatio);
    final baselineX =
        chartRect.left +
        ((0 - bounds.minVal) / (bounds.maxVal - bounds.minVal)) *
            chartRect.width;

    for (int cIdx = 0; cIdx < categories.length; cIdx++) {
      final category = categories[cIdx];
      final slotTop = chartRect.top + (cIdx * slotHeight);
      final groupTop = slotTop + (slotHeight - groupHeight) / 2;

      if (variant == CarbonBarChartVariant.stacked) {
        final barHeight = groupHeight.clamp(
          CarbonBarChartLayout.minBarThickness,
          CarbonBarChartLayout.maxBarThickness,
        );
        final barTop = groupTop + (groupHeight - barHeight) / 2;

        double currentPositiveX = baselineX;
        double currentNegativeX = baselineX;

        for (int sIdx = 0; sIdx < visibleSeries.length; sIdx++) {
          final s = visibleSeries[sIdx];
          final color = s.color ?? palette[sIdx % palette.length];
          final item = s.items.firstWhere(
            (it) => it.category == category,
            orElse: () => CarbonBarChartItem(category: category, value: 0),
          );

          if (item.value == 0) continue;

          final valWidth =
              (item.value.abs() / (bounds.maxVal - bounds.minVal)) *
              chartRect.width;

          Rect rect;
          if (item.value > 0) {
            rect = Rect.fromLTRB(
              currentPositiveX,
              barTop,
              currentPositiveX + valWidth,
              barTop + barHeight,
            );
            currentPositiveX += valWidth;
          } else {
            rect = Rect.fromLTRB(
              currentNegativeX - valWidth,
              barTop,
              currentNegativeX,
              barTop + barHeight,
            );
            currentNegativeX -= valWidth;
          }

          bars.add(
            CarbonBoundBar(rect: rect, color: color, series: s, item: item),
          );
        }
      } else {
        final barCount = visibleSeries.length;
        final totalPadding = (barCount - 1) * CarbonBarChartLayout.barPadding;
        final rawBarHeight = (groupHeight - totalPadding) / barCount;
        final barHeight = rawBarHeight.clamp(
          CarbonBarChartLayout.minBarThickness,
          CarbonBarChartLayout.maxBarThickness,
        );

        for (int sIdx = 0; sIdx < barCount; sIdx++) {
          final s = visibleSeries[sIdx];
          final color = s.color ?? palette[sIdx % palette.length];
          final item = s.items.firstWhere(
            (it) => it.category == category,
            orElse: () => CarbonBarChartItem(category: category, value: 0),
          );

          final barTop =
              groupTop + sIdx * (barHeight + CarbonBarChartLayout.barPadding);
          final valX =
              chartRect.left +
              ((item.value - bounds.minVal) / (bounds.maxVal - bounds.minVal)) *
                  chartRect.width;

          final rect = Rect.fromLTRB(
            math.min(baselineX, valX),
            barTop,
            math.max(baselineX, valX),
            barTop + barHeight,
          );

          bars.add(
            CarbonBoundBar(rect: rect, color: color, series: s, item: item),
          );
        }
      }
    }
  }

  return bars;
}

class CarbonBarChartPainter extends CustomPainter {
  const CarbonBarChartPainter({
    required this.variant,
    required this.orientation,
    required this.visibleSeries,
    required this.categories,
    required this.chartRect,
    required this.bars,
    required this.showGridLines,
    required this.showAxes,
    required this.barCornerRadius,
    required this.xAxisLabel,
    required this.yAxisLabel,
    required this.chartTokens,
    required this.colorScheme,
    required this.hoveredBar,
  });

  final CarbonBarChartVariant variant;
  final CarbonBarChartOrientation orientation;
  final List<CarbonBarChartSeries> visibleSeries;
  final List<String> categories;
  final Rect chartRect;
  final List<CarbonBoundBar> bars;
  final bool showGridLines;
  final bool showAxes;
  final double barCornerRadius;
  final String? xAxisLabel;
  final String? yAxisLabel;
  final CarbonChartTokens chartTokens;
  final CarbonColorScheme colorScheme;
  final CarbonHoveredBar? hoveredBar;

  @override
  void paint(Canvas canvas, Size size) {
    if (visibleSeries.isEmpty || categories.isEmpty) {
      CarbonChartUtils.paintEmptyState(
        canvas,
        chartRect,
        'No data to display',
        colorScheme.contentMuted,
      );
      return;
    }

    final bounds = calculateBarValueBounds(visibleSeries, categories, variant);
    final isVertical = orientation == CarbonBarChartOrientation.vertical;

    if (showGridLines) {
      _paintGrid(canvas, isVertical);
    }
    if (showAxes) {
      _paintAxes(canvas, bounds, isVertical);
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

    for (final bar in bars) {
      final isHovered =
          hoveredBar != null &&
          hoveredBar!.series.name == bar.series.name &&
          hoveredBar!.item.category == bar.item.category &&
          hoveredBar!.item.value == bar.item.value;

      final paint = Paint()
        ..color = isHovered ? bar.color.withValues(alpha: 0.88) : bar.color
        ..style = PaintingStyle.fill
        ..isAntiAlias = true;

      if (barCornerRadius > 0) {
        final rrect = RRect.fromRectAndRadius(
          bar.rect,
          Radius.circular(barCornerRadius),
        );
        canvas.drawRRect(rrect, paint);
        if (isHovered) {
          final strokePaint = Paint()
            ..color = chartTokens.colorTitle
            ..strokeWidth = 1.5
            ..style = PaintingStyle.stroke;
          canvas.drawRRect(rrect, strokePaint);
        }
      } else {
        canvas.drawRect(bar.rect, paint);
        if (isHovered) {
          final strokePaint = Paint()
            ..color = chartTokens.colorTitle
            ..strokeWidth = 1.5
            ..style = PaintingStyle.stroke;
          canvas.drawRect(bar.rect, strokePaint);
        }
      }
    }
  }

  void _paintGrid(Canvas canvas, bool isVertical) {
    final gridPaint = Paint()
      ..color = chartTokens.colorGridLine
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    const gridCount = CarbonBarChartLayout.gridLineCount;
    for (int i = 0; i <= gridCount; i++) {
      final t = i / gridCount;
      if (isVertical) {
        final yPos = chartRect.bottom - (t * chartRect.height);
        canvas.drawLine(
          Offset(chartRect.left, yPos),
          Offset(chartRect.right, yPos),
          gridPaint,
        );
      } else {
        final xPos = chartRect.left + (t * chartRect.width);
        canvas.drawLine(
          Offset(xPos, chartRect.top),
          Offset(xPos, chartRect.bottom),
          gridPaint,
        );
      }
    }
  }

  void _paintAxes(
    Canvas canvas,
    CarbonBarNumericBounds bounds,
    bool isVertical,
  ) {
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

    const gridCount = CarbonBarChartLayout.gridLineCount;
    final labelStyle = TextStyle(
      color: chartTokens.colorLabel,
      fontSize:
          DimensionRawTokens.dimension150 -
          DimensionRawTokens.dimensionOutOfSystem25,
      fontWeight: FontWeight.w400,
    );

    if (isVertical) {
      for (int i = 0; i <= gridCount; i++) {
        final t = i / gridCount;
        final yPos = chartRect.bottom - (t * chartRect.height);
        final val = bounds.minVal + (t * (bounds.maxVal - bounds.minVal));
        final tp = TextPainter(
          text: TextSpan(
            text: CarbonChartUtils.formatValue(val),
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

      final slotWidth = chartRect.width / categories.length;
      for (int i = 0; i < categories.length; i++) {
        final xPos = chartRect.left + (i * slotWidth) + (slotWidth / 2);
        final tp = TextPainter(
          text: TextSpan(text: categories[i], style: labelStyle),
          textDirection: TextDirection.ltr,
          textAlign: TextAlign.center,
        )..layout();
        tp.paint(canvas, Offset(xPos - (tp.width / 2), chartRect.bottom + 6));
      }
    } else {
      for (int i = 0; i <= gridCount; i++) {
        final t = i / gridCount;
        final xPos = chartRect.left + (t * chartRect.width);
        final val = bounds.minVal + (t * (bounds.maxVal - bounds.minVal));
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

      final slotHeight = chartRect.height / categories.length;
      for (int i = 0; i < categories.length; i++) {
        final yPos = chartRect.top + (i * slotHeight) + (slotHeight / 2);
        final tp = TextPainter(
          text: TextSpan(text: categories[i], style: labelStyle),
          textDirection: TextDirection.ltr,
          textAlign: TextAlign.right,
        )..layout();
        tp.paint(
          canvas,
          Offset(chartRect.left - tp.width - 8, yPos - (tp.height / 2)),
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant CarbonBarChartPainter oldDelegate) {
    return oldDelegate.variant != variant ||
        oldDelegate.orientation != orientation ||
        oldDelegate.visibleSeries != visibleSeries ||
        oldDelegate.categories != categories ||
        oldDelegate.chartRect != chartRect ||
        oldDelegate.bars != bars ||
        oldDelegate.chartTokens != chartTokens ||
        oldDelegate.hoveredBar != hoveredBar;
  }
}
