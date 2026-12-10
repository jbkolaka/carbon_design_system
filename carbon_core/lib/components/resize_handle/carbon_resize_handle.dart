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

/// {@category Resize handle}
library;

import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Direction a [CarbonResizeHandle] can be dragged in.
enum CarbonResizeHandleDirection {
  /// Vertical divider dragged left/right to change a panel width.
  horizontal,

  /// Horizontal divider dragged up/down to change a panel height.
  vertical,
}

/// Thin draggable divider used to resize adjacent panels.
class CarbonResizeHandle extends StatefulWidget {
  const CarbonResizeHandle({
    super.key,
    required this.direction,
    required this.onDrag,
    this.semanticsLabel = 'Resize panel',
  });

  final CarbonResizeHandleDirection direction;
  final ValueChanged<double> onDrag;
  final String semanticsLabel;

  @override
  State<CarbonResizeHandle> createState() => _CarbonResizeHandleState();
}

class _CarbonResizeHandleState extends State<CarbonResizeHandle> {
  static const double _keyboardStep = 16.0;
  bool _hovering = false;

  bool get _isHorizontal =>
      widget.direction == CarbonResizeHandleDirection.horizontal;

  @override
  Widget build(BuildContext context) {
    final tokens = CarbonTheme.of(context)
        .componentsTokens(context)
        .resizeHandle;
    final lineColor = _hovering ? tokens.colorHandleActive : tokens.colorHandle;

    return Semantics(
      label: widget.semanticsLabel,
      child: MouseRegion(
        cursor: _isHorizontal
            ? SystemMouseCursors.resizeLeftRight
            : SystemMouseCursors.resizeUpDown,
        onEnter: (_) => setState(() => _hovering = true),
        onExit: (_) => setState(() => _hovering = false),
        child: Focus(
          onKeyEvent: (node, event) {
            if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
              return KeyEventResult.ignored;
            }
            final delta = _keyboardDelta(event.logicalKey);
            if (delta == 0) return KeyEventResult.ignored;
            widget.onDrag(delta);
            return KeyEventResult.handled;
          },
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onHorizontalDragUpdate: _isHorizontal
                ? (details) => widget.onDrag(details.delta.dx)
                : null,
            onVerticalDragUpdate: _isHorizontal
                ? null
                : (details) => widget.onDrag(details.delta.dy),
            child: SizedBox(
              width: _isHorizontal ? tokens.sizeHitThickness : null,
              height: _isHorizontal ? null : tokens.sizeHitThickness,
              child: Center(
                child: Container(
                  width: _isHorizontal
                      ? tokens.sizeVisualThickness
                      : double.infinity,
                  height: _isHorizontal
                      ? double.infinity
                      : tokens.sizeVisualThickness,
                  color: lineColor,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  double _keyboardDelta(LogicalKeyboardKey key) {
    if (_isHorizontal) {
      if (key == LogicalKeyboardKey.arrowLeft) return -_keyboardStep;
      if (key == LogicalKeyboardKey.arrowRight) return _keyboardStep;
    } else {
      if (key == LogicalKeyboardKey.arrowUp) return -_keyboardStep;
      if (key == LogicalKeyboardKey.arrowDown) return _keyboardStep;
    }
    return 0;
  }
}
