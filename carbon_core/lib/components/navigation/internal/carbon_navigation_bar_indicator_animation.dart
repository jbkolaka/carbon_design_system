/*
 * // Software Name: Carbon Design System Flutter
 * // SPDX-FileCopyrightText: Copyright (c) IBM Corp.
 * // SPDX-License-Identifier: Apache-2.0
 * //
 * // This software is distributed under the Apache-2.0 license,
 * // the text of which is available at https://www.apache.org/licenses/LICENSE-2.0
 * // or see the "LICENSE" file for more details.
 * //
 * // Software description: Flutter library of reusable graphical components
 * //
 */

/// @nodoc
library;

import 'package:material_ui/material_ui.dart';
import 'package:carbon_global_raw_tokens/motion_raw_tokens.dart' as motion;
import 'package:carbon_theme_contract/theme/tokens/components/carbon_bar_tokens.dart';

/// A custom painter for drawing an animated navigation bar indicator.
///
/// The indicator expands from the center of the tab outwards to its edges,
/// creating a smooth animation effect when a tab becomes selected.
class _CarbonIndicatorPainter extends CustomPainter {
  /// The animation value (0.0 to 1.0) controlling the expansion from center.
  final double animationValue;

  /// The color of the indicator line.
  final Color color;

  /// The height (thickness) of the indicator line.
  final double thickness;

  /// The width of the tab (used to determine expansion limits).
  final double tabWidth;

  /// The border radius of the indicator.
  final double borderRadius;

  _CarbonIndicatorPainter({
    required this.animationValue,
    required this.color,
    required this.thickness,
    required this.tabWidth,
    required this.borderRadius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    /// Calculate the expansion: starts from center and expands to edges
    final centerX = tabWidth / 2;
    final maxExpansion = tabWidth / 2;
    final currentExpansion = maxExpansion * animationValue;

    /// Starting point (left edge) and ending point (right edge) of the indicator
    final startX = centerX - currentExpansion;
    final endX = centerX + currentExpansion;
    final rectWidth = endX - startX;

    /// Only draw if width is positive
    if (rectWidth > 0) {
      final rect = Rect.fromLTWH(startX, 0, rectWidth, thickness);
      final rrect = RRect.fromRectAndRadius(
        rect,
        Radius.circular(borderRadius),
      );

      final paint = Paint()
        ..color = color
        ..style = PaintingStyle.fill;

      canvas.drawRRect(rrect, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _CarbonIndicatorPainter oldDelegate) {
    return oldDelegate.animationValue != animationValue ||
        oldDelegate.color != color ||
        oldDelegate.thickness != thickness ||
        oldDelegate.tabWidth != tabWidth ||
        oldDelegate.borderRadius != borderRadius;
  }
}

/// A widget that renders an animated indicator with expansion from center animation.
///
/// Supports an optional [externalController] to allow the parent widget to
/// control the animation lifecycle. This is required on iOS where
/// [CupertinoTabBar] rebuilds items from scratch on each tap, preventing
/// [didUpdateWidget] from being called.
class CarbonAnimatedIndicator extends StatefulWidget {
  /// Whether the indicator should be visible and animated.
  final bool isSelected;

  /// The color of the indicator.
  final Color color;

  /// The height (thickness) of the indicator line.
  final double thickness;

  /// The width of the tab containing this indicator.
  final double tabWidth;

  /// The border radius of the indicator.
  final double borderRadius;

  /// The duration of the animation.
  final Duration animationDuration;

  /// Optional external [AnimationController] managed by the parent widget.
  ///
  /// When provided, the widget uses this controller instead of creating its own.
  /// This is necessary on iOS to survive tab rebuilds.
  final AnimationController? externalController;

  const CarbonAnimatedIndicator({
    super.key,
    required this.isSelected,
    required this.color,
    required this.thickness,
    required this.tabWidth,
    required this.borderRadius,
    this.animationDuration = motion.durationModerate02,
    this.externalController, //240 Optional external controller for iOS
  });

  @override
  State<CarbonAnimatedIndicator> createState() =>
      _CarbonAnimatedIndicatorState();
}

class _CarbonAnimatedIndicatorState extends State<CarbonAnimatedIndicator>
    with SingleTickerProviderStateMixin {
  AnimationController? _internalController;

  /// Use external controller if provided, otherwise fallback to internal
  AnimationController get _controller =>
      widget.externalController ?? _internalController!;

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

    /// Only create internal controller if no external one is provided (Android)
    if (widget.externalController == null) {
      _internalController = AnimationController(
        duration: widget.animationDuration,
        vsync: this,
      );

      /// Animate from 0 to 1 on first render if selected (Android)
      if (widget.isSelected) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          if (_shouldDisableAnimations()) {
            _internalController?.value = 1.0;
          } else {
            _internalController?.animateTo(
              1.0,
              duration: widget.animationDuration,
              curve: motion.motion(
                motion.EasingName.standard,
                motion.EasingMode.productive,
              ),
            );
          }
        });
      } else {
        _internalController?.value = 0.0;
      }
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (widget.externalController == null && _internalController != null) {
      _internalController!.value = widget.isSelected ? 1.0 : 0.0;
    }
  }

  @override
  void didUpdateWidget(covariant CarbonAnimatedIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);

    /// Only handle animation here for Android (internal controller)
    /// iOS animations are driven by the external controller in CarbonTabBar
    if (widget.externalController == null &&
        widget.isSelected != oldWidget.isSelected) {
      if (_shouldDisableAnimations()) {
        _controller.value = widget.isSelected ? 1.0 : 0.0;
      } else {
        _controller.animateTo(
          widget.isSelected ? 1.0 : 0.0,
          duration: widget.animationDuration,
          curve: motion.motion(
            motion.EasingName.standard,
            motion.EasingMode.productive,
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    /// Only dispose internal controller, never the external one
    _internalController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.thickness,
      width: widget.tabWidth,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return CustomPaint(
            painter: _CarbonIndicatorPainter(
              animationValue: _controller.value,
              color: widget.color,
              thickness: widget.thickness,
              tabWidth: widget.tabWidth,
              borderRadius: widget.borderRadius,
            ),
          );
        },
      ),
    );
  }
}

/// Extension to easily access indicator animation properties from bar tokens.
extension CarbonBarTokensIndicatorExtension on CarbonBarTokens {
  /// Gets the animation duration for the indicator.
  Duration getIndicatorAnimationDuration() {
    return motion.durationModerate02;
  }
}
