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

import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Shared palette and rendering helpers for Carbon chart components.
abstract final class CarbonChartUtils {
  /// 14-color Carbon categorical chart palette.
  static const List<Color> categoricalPalette = [
    Color(0xFF6929C4),
    Color(0xFF1192E8),
    Color(0xFF005D5D),
    Color(0xFF9F1853),
    Color(0xFFFA4D56),
    Color(0xFF570408),
    Color(0xFF198038),
    Color(0xFF002D9C),
    Color(0xFFB28600),
    Color(0xFF009D9A),
    Color(0xFF8A3800),
    Color(0xFF8A3FFC),
    Color(0xFF007D79),
    Color(0xFF5B0E4E),
  ];

  /// Formats numeric axis/tooltip values concisely (`1.2M`, `3.4k`, integers).
  static String formatValue(double value) {
    if (value.abs() >= 1000000) {
      return '${(value / 1000000).toStringAsFixed(1)}M';
    }
    if (value.abs() >= 1000) {
      return '${(value / 1000).toStringAsFixed(1)}k';
    }
    if (value == value.roundToDouble()) {
      return value.toInt().toString();
    }
    return value.toStringAsFixed(1);
  }

  /// Paints centered empty-state text inside [bounds].
  static void paintEmptyState(
    Canvas canvas,
    Rect bounds,
    String message,
    Color textColor,
  ) {
    final tp = TextPainter(
      text: TextSpan(
        text: message,
        style: TextStyle(
          color: textColor,
          fontSize: 13,
          fontWeight: FontWeight.w400,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    tp.paint(
      canvas,
      Offset(
        bounds.center.dx - (tp.width / 2),
        bounds.center.dy - (tp.height / 2),
      ),
    );
  }

  /// Paints the Y-axis title above the top-left corner of [chartRect].
  static void paintYAxisTitle(Canvas canvas, Rect chartRect, String label, Color color) {
    final tp = TextPainter(
      text: TextSpan(
        text: label,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    tp.paint(
      canvas,
      Offset(chartRect.left, chartRect.top - tp.height - 4),
    );
  }

  /// Paints the X-axis title below the bottom-right corner of [chartRect].
  static void paintXAxisTitle(Canvas canvas, Rect chartRect, String label, Color color) {
    final tp = TextPainter(
      text: TextSpan(
        text: label,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.right,
    )..layout();

    tp.paint(
      canvas,
      Offset(chartRect.right - tp.width, chartRect.bottom + 18),
    );
  }
}

/// Interactive legend entry shared across Carbon charts.
class CarbonChartLegendItem extends StatelessWidget {
  const CarbonChartLegendItem({
    super.key,
    required this.name,
    required this.color,
    required this.textColor,
    this.isDisabled = false,
    this.isCircularSwatch = false,
    this.swatchSize = 12.0,
    this.swatchRadius = 2.0,
    this.onTap,
  });

  final String name;
  final Color color;
  final Color textColor;
  final bool isDisabled;
  final bool isCircularSwatch;
  final double swatchSize;
  final double swatchRadius;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final space = CarbonTheme.of(context).spaceScheme(context);
    final row = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: swatchSize,
            height: swatchSize,
            decoration: BoxDecoration(
              color: isDisabled ? color.withValues(alpha: 0.25) : color,
              shape: isCircularSwatch ? BoxShape.circle : BoxShape.rectangle,
              borderRadius: isCircularSwatch
                  ? null
                  : BorderRadius.circular(swatchRadius),
            ),
          ),
          SizedBox(width: space.fixedExtraSmall),
          Text(
            name,
            style: TextStyle(
              fontSize: 12,
              color: isDisabled ? textColor.withValues(alpha: 0.4) : textColor,
              fontWeight: FontWeight.w400,
              decoration: isDisabled ? TextDecoration.lineThrough : null,
            ),
          ),
        ],
      ),
    );

    if (onTap == null) {
      return row;
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(2),
      child: row,
    );
  }
}

/// Floating Carbon-styled tooltip card anchored inside a chart [Stack].
class CarbonChartTooltipCard extends StatelessWidget {
  const CarbonChartTooltipCard({
    super.key,
    required this.left,
    required this.top,
    required this.width,
    required this.child,
  });

  final double left;
  final double top;
  final double width;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final chartTokens = CarbonTheme.of(context).componentsTokens(context).chart;
    final colors = CarbonTheme.of(context).colorScheme(context);

    return Positioned(
      left: left,
      top: top,
      child: IgnorePointer(
        child: Container(
          width: width,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            color: chartTokens.colorTooltipBg,
            borderRadius: BorderRadius.circular(chartTokens.borderRadius),
            boxShadow: [
              BoxShadow(
                color: colors.alwaysBlack.withValues(alpha: 0.22),
                offset: const Offset(0, 3),
                blurRadius: 8,
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}
