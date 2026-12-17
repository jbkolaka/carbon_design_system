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

import 'package:carbon_core/components/popover/carbon_popover.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Shared geometry, alignment, and token helpers for Carbon overlay surfaces
/// ([CarbonPopover], [CarbonTooltip], and [CarbonToggleTip]).
class CarbonPopoverStyleModifier {
  static Color getBackgroundColor(
    BuildContext context, {
    required bool highContrast,
  }) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).popover;
    return highContrast ? tokens.colorBgHighContrast : tokens.colorBg;
  }

  static Color getBorderColor(
    BuildContext context, {
    required bool highContrast,
  }) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).popover;
    return highContrast ? tokens.colorBgHighContrast : tokens.colorBorder;
  }

  static Color getTextColor(
    BuildContext context, {
    required bool highContrast,
  }) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).popover;
    return highContrast ? tokens.colorTextHighContrast : tokens.colorText;
  }

  static List<BoxShadow> getDropShadow(BuildContext context) {
    final colors = CarbonTheme.of(context).colorScheme(context);
    return [
      BoxShadow(
        color: colors.alwaysBlack.withValues(alpha: 0.2),
        blurRadius: 6,
        offset: const Offset(0, 2),
      ),
    ];
  }

  static Alignment targetAnchor(CarbonPopoverAlignment align) {
    return switch (align) {
      CarbonPopoverAlignment.top => Alignment.topCenter,
      CarbonPopoverAlignment.topStart => Alignment.topLeft,
      CarbonPopoverAlignment.topEnd => Alignment.topRight,
      CarbonPopoverAlignment.bottom => Alignment.bottomCenter,
      CarbonPopoverAlignment.bottomStart => Alignment.bottomLeft,
      CarbonPopoverAlignment.bottomEnd => Alignment.bottomRight,
      CarbonPopoverAlignment.left => Alignment.centerLeft,
      CarbonPopoverAlignment.leftStart => Alignment.topLeft,
      CarbonPopoverAlignment.leftEnd => Alignment.bottomLeft,
      CarbonPopoverAlignment.right => Alignment.centerRight,
      CarbonPopoverAlignment.rightStart => Alignment.topRight,
      CarbonPopoverAlignment.rightEnd => Alignment.bottomRight,
    };
  }

  static Alignment followerAnchor(CarbonPopoverAlignment align) {
    return switch (align) {
      CarbonPopoverAlignment.top => Alignment.bottomCenter,
      CarbonPopoverAlignment.topStart => Alignment.bottomLeft,
      CarbonPopoverAlignment.topEnd => Alignment.bottomRight,
      CarbonPopoverAlignment.bottom => Alignment.topCenter,
      CarbonPopoverAlignment.bottomStart => Alignment.topLeft,
      CarbonPopoverAlignment.bottomEnd => Alignment.topRight,
      CarbonPopoverAlignment.left => Alignment.centerRight,
      CarbonPopoverAlignment.leftStart => Alignment.topRight,
      CarbonPopoverAlignment.leftEnd => Alignment.bottomRight,
      CarbonPopoverAlignment.right => Alignment.centerLeft,
      CarbonPopoverAlignment.rightStart => Alignment.topLeft,
      CarbonPopoverAlignment.rightEnd => Alignment.bottomLeft,
    };
  }

  static Offset alignmentOffset(
    CarbonPopoverAlignment align,
    double offset, {
    required double caretHeight,
    required bool hasCaret,
  }) {
    final distance = offset + (hasCaret ? caretHeight : 0.0);
    return switch (align) {
      CarbonPopoverAlignment.top ||
      CarbonPopoverAlignment.topStart ||
      CarbonPopoverAlignment.topEnd => Offset(0, -distance),
      CarbonPopoverAlignment.bottom ||
      CarbonPopoverAlignment.bottomStart ||
      CarbonPopoverAlignment.bottomEnd => Offset(0, distance),
      CarbonPopoverAlignment.left ||
      CarbonPopoverAlignment.leftStart ||
      CarbonPopoverAlignment.leftEnd => Offset(-distance, 0),
      CarbonPopoverAlignment.right ||
      CarbonPopoverAlignment.rightStart ||
      CarbonPopoverAlignment.rightEnd => Offset(distance, 0),
    };
  }
}

/// Painter to draw the triangular caret tip on popover/tooltip surfaces.
class CarbonPopoverCaretPainter extends CustomPainter {
  const CarbonPopoverCaretPainter({
    required this.align,
    required this.backgroundColor,
    required this.borderColor,
    required this.caretWidth,
    required this.caretHeight,
    this.borderWidth = 1.0,
  });

  final CarbonPopoverAlignment align;
  final Color backgroundColor;
  final Color borderColor;
  final double caretWidth;
  final double caretHeight;
  final double borderWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final fillPaint = Paint()
      ..color = backgroundColor
      ..style = PaintingStyle.fill;
    final strokePaint = Paint()
      ..color = borderColor
      ..strokeWidth = borderWidth
      ..style = PaintingStyle.stroke;

    final path = Path();
    final w = caretWidth;
    final h = caretHeight;

    switch (align) {
      case CarbonPopoverAlignment.bottom:
      case CarbonPopoverAlignment.bottomStart:
      case CarbonPopoverAlignment.bottomEnd:
        final centerX = align == CarbonPopoverAlignment.bottomStart
            ? w
            : (align == CarbonPopoverAlignment.bottomEnd
                  ? size.width - w
                  : size.width / 2);
        path
          ..moveTo(centerX - w / 2, 0)
          ..lineTo(centerX, -h)
          ..lineTo(centerX + w / 2, 0)
          ..close();
      case CarbonPopoverAlignment.top:
      case CarbonPopoverAlignment.topStart:
      case CarbonPopoverAlignment.topEnd:
        final centerX = align == CarbonPopoverAlignment.topStart
            ? w
            : (align == CarbonPopoverAlignment.topEnd
                  ? size.width - w
                  : size.width / 2);
        path
          ..moveTo(centerX - w / 2, size.height)
          ..lineTo(centerX, size.height + h)
          ..lineTo(centerX + w / 2, size.height)
          ..close();
      case CarbonPopoverAlignment.right:
      case CarbonPopoverAlignment.rightStart:
      case CarbonPopoverAlignment.rightEnd:
        final centerY = align == CarbonPopoverAlignment.rightStart
            ? w
            : (align == CarbonPopoverAlignment.rightEnd
                  ? size.height - w
                  : size.height / 2);
        path
          ..moveTo(0, centerY - w / 2)
          ..lineTo(-h, centerY)
          ..lineTo(0, centerY + w / 2)
          ..close();
      case CarbonPopoverAlignment.left:
      case CarbonPopoverAlignment.leftStart:
      case CarbonPopoverAlignment.leftEnd:
        final centerY = align == CarbonPopoverAlignment.leftStart
            ? w
            : (align == CarbonPopoverAlignment.leftEnd
                  ? size.height - w
                  : size.height / 2);
        path
          ..moveTo(size.width, centerY - w / 2)
          ..lineTo(size.width + h, centerY)
          ..lineTo(size.width, centerY + w / 2)
          ..close();
    }

    canvas.drawPath(path, fillPaint);
    canvas.drawPath(path, strokePaint);
  }

  @override
  bool shouldRepaint(covariant CarbonPopoverCaretPainter oldDelegate) {
    return align != oldDelegate.align ||
        backgroundColor != oldDelegate.backgroundColor ||
        borderColor != oldDelegate.borderColor ||
        caretWidth != oldDelegate.caretWidth ||
        caretHeight != oldDelegate.caretHeight;
  }
}
