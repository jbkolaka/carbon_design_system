import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';

/// Carbon loading spinner.
///
/// Mirrors `carbon-components-ember`'s `<Loading>` component.
import 'loading.props.dart';
import 'loading.styles.dart';

class CLoading extends StatefulWidget {
  const CLoading({
    super.key,
    this.active = true,
    this.small = false,
    this.withOverlay = true,
    this.description = 'loading',
  });

  /// Whether the spinner is active.
  final bool active;

  /// Small spinner variant.
  final bool small;

  /// Whether to render the overlay backdrop.
  final bool withOverlay;

  /// Accessible label.
  final String description;

  CLoadingProps get props => CLoadingProps(
        active: active,
        small: small,
        withOverlay: withOverlay,
        description: description,
      );

  @override
  State<CLoading> createState() => _CLoadingState();
}

class _CLoadingState extends State<CLoading>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: CLoadingStyles.duration,
    );
    if (widget.active) _controller.repeat();
  }

  @override
  void didUpdateWidget(covariant CLoading oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.active && !_controller.isAnimating) {
      _controller.repeat();
    } else if (!widget.active && _controller.isAnimating) {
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
    final tokens = context.tokens;
    final size = widget.small ? CLoadingStyles.smallSize : CLoadingStyles.normalSize;
    final stroke = widget.small ? CLoadingStyles.smallStroke : CLoadingStyles.normalStroke;

    Widget spinner = Semantics(
      label: widget.description,
      liveRegion: widget.active,
      child: SizedBox(
        width: size,
        height: size,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Transform.rotate(
              angle: _controller.value * 2 * math.pi,
              child: child,
            );
          },
          child: CustomPaint(
            painter: _CLoadingPainter(
              color: tokens.interactive,
              trackColor: widget.small ? tokens.borderSubtle01 : const Color(0x00000000),
              strokeWidth: stroke,
            ),
          ),
        ),
      ),
    );

    if (!widget.withOverlay) return spinner;

    return Container(
      color: tokens.overlay,
      alignment: Alignment.center,
      child: spinner,
    );
  }
}

class _CLoadingPainter extends CustomPainter {
  _CLoadingPainter({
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
    // Draw an arc like Carbon spinner.
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      math.pi * 1.25,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _CLoadingPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.trackColor != trackColor ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
