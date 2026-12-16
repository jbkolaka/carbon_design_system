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

/// {@category Loading}
library;

import 'dart:math' as math;

import 'package:carbon_core/components/loading/internal/carbon_loading_style_modifier.dart';
import 'package:material_ui/material_ui.dart';

/// Carbon loading spinner with optional full-screen backdrop overlay.
class CarbonLoading extends StatefulWidget {
  const CarbonLoading({
    super.key,
    this.active = true,
    this.small = false,
    this.withOverlay = true,
    this.description = 'loading',
  });

  /// Whether the spinner animation is active.
  final bool active;

  /// Whether to render the compact 16px variant.
  final bool small;

  /// Whether to render a semi-transparent backdrop behind the spinner.
  final bool withOverlay;

  /// Accessible label for screen readers.
  final String description;

  @override
  State<CarbonLoading> createState() => _CarbonLoadingState();
}

class _CarbonLoadingState extends State<CarbonLoading>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _reduceMotion = false;

  bool _shouldDisableAnimations() {
    if (MediaQuery.disableAnimationsOf(context)) return true;
    return View.of(context)
        .platformDispatcher
        .accessibilityFeatures
        .reduceMotion;
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: CarbonLoadingStyleModifier.animationDuration,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduceMotion = _shouldDisableAnimations();
    if (reduceMotion == _reduceMotion) {
      _syncAnimation();
      return;
    }
    _reduceMotion = reduceMotion;
    _syncAnimation();
  }

  @override
  void didUpdateWidget(covariant CarbonLoading oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncAnimation();
  }

  void _syncAnimation() {
    if (widget.active && !_reduceMotion) {
      if (!_controller.isAnimating) _controller.repeat();
    } else if (_controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = CarbonLoadingStyleModifier.getSize(
      context,
      small: widget.small,
    );
    final stroke = CarbonLoadingStyleModifier.getStrokeWidth(
      context,
      small: widget.small,
    );

    final paint = CustomPaint(
      painter: _CarbonLoadingPainter(
        color: CarbonLoadingStyleModifier.getSpinnerColor(context),
        trackColor: CarbonLoadingStyleModifier.getTrackColor(
          context,
          small: widget.small,
        ),
        strokeWidth: stroke,
      ),
    );

    final spinner = Semantics(
      label: widget.description,
      liveRegion: widget.active,
      child: SizedBox(
        width: size,
        height: size,
        child: _reduceMotion
            ? paint
            : AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return Transform.rotate(
                    angle: _controller.value * 2 * math.pi,
                    child: child,
                  );
                },
                child: paint,
              ),
      ),
    );

    if (!widget.withOverlay) return spinner;

    return Container(
      color: CarbonLoadingStyleModifier.getOverlayColor(context),
      alignment: Alignment.center,
      child: spinner,
    );
  }
}

class _CarbonLoadingPainter extends CustomPainter {
  _CarbonLoadingPainter({
    required this.color,
    required this.trackColor,
    required this.strokeWidth,
  });

  final Color color;
  final Color trackColor;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final center = rect.center;
    final radius = (math.min(size.width, size.height) - strokeWidth) / 2;

    if (trackColor.a > 0) {
      final trackPaint = Paint()
        ..color = trackColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth;
      canvas.drawCircle(center, radius, trackPaint);
    }

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.butt;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      math.pi * 1.25,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _CarbonLoadingPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.trackColor != trackColor ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
