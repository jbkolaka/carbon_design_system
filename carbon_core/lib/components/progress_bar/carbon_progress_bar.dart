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

/// {@category Progress bar}
library;

import 'package:carbon_core/components/progress_bar/internal/carbon_progress_bar_style_modifier.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:carbon_global_raw_tokens/motion_raw_tokens.dart' as motion;
import 'package:material_ui/material_ui.dart';

/// Height variants for [CarbonProgressBar].
enum CarbonProgressBarSize { small, big }

/// Status states for [CarbonProgressBar].
enum CarbonProgressBarStatus { active, finished, error }

/// Visual layout type for [CarbonProgressBar].
enum CarbonProgressBarType { defaultType, inline, indented }

/// Carbon Progress Bar communicating the status and progress of ongoing
/// operations in determinate or indeterminate mode.
class CarbonProgressBar extends StatefulWidget {
  const CarbonProgressBar({
    super.key,
    this.label,
    this.helperText,
    this.hideLabel = false,
    this.value,
    this.max = 100.0,
    this.size = CarbonProgressBarSize.big,
    this.status = CarbonProgressBarStatus.active,
    this.type = CarbonProgressBarType.defaultType,
  }) : assert(max > 0, 'max must be greater than 0');

  final String? label;
  final String? helperText;
  final bool hideLabel;
  final double? value;
  final double max;
  final CarbonProgressBarSize size;
  final CarbonProgressBarStatus status;
  final CarbonProgressBarType type;

  @override
  State<CarbonProgressBar> createState() => _CarbonProgressBarState();
}

class _CarbonProgressBarState extends State<CarbonProgressBar>
    with SingleTickerProviderStateMixin {
  AnimationController? _indeterminateController;
  bool _reduceMotion = false;

  bool get _isIndeterminate => widget.value == null;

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
    if (_isIndeterminate) {
      _startIndeterminateAnimation();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduceMotion = _shouldDisableAnimations();
    if (reduceMotion == _reduceMotion) return;
    _reduceMotion = reduceMotion;
    if (_isIndeterminate && _reduceMotion) {
      _stopIndeterminateAnimation();
    } else if (_isIndeterminate &&
        !_reduceMotion &&
        _indeterminateController == null) {
      _startIndeterminateAnimation();
    }
  }

  @override
  void didUpdateWidget(covariant CarbonProgressBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_isIndeterminate &&
        !_reduceMotion &&
        _indeterminateController == null) {
      _startIndeterminateAnimation();
    } else if ((!_isIndeterminate || _reduceMotion) &&
        _indeterminateController != null) {
      _stopIndeterminateAnimation();
    }
  }

  void _startIndeterminateAnimation() {
    _indeterminateController = AnimationController(
      vsync: this,
      duration: CarbonProgressBarStyleModifier.indeterminateCycleDuration,
    )..repeat();
  }

  void _stopIndeterminateAnimation() {
    _indeterminateController?.dispose();
    _indeterminateController = null;
  }

  @override
  void dispose() {
    _indeterminateController?.dispose();
    super.dispose();
  }

  Widget _buildTrack(BuildContext context) {
    final trackHeight = CarbonProgressBarStyleModifier.getTrackHeight(
      context,
      widget.size,
    );
    final trackColor = CarbonProgressBarStyleModifier.getTrackColor(context);
    final barColor = CarbonProgressBarStyleModifier.getBarColor(
      context,
      widget.status,
    );

    final effectiveRatio = widget.status == CarbonProgressBarStatus.finished
        ? 1.0
        : (widget.value == null
              ? 0.0
              : (widget.value! / widget.max).clamp(0.0, 1.0));

    final Widget barContent;
    if (_isIndeterminate &&
        widget.status != CarbonProgressBarStatus.finished &&
        _indeterminateController != null &&
        !_reduceMotion) {
      barContent = AnimatedBuilder(
        animation: _indeterminateController!,
        builder: (context, child) {
          final t = _indeterminateController!.value;
          final startOffset = (t * 1.5 - 0.5).clamp(0.0, 1.0);
          final endOffset = (t * 1.5).clamp(0.0, 1.0);
          final widthFraction = (endOffset - startOffset).clamp(0.15, 0.5);

          return Align(
            alignment: Alignment(-1.0 + 2.0 * t, 0.0),
            child: FractionallySizedBox(
              widthFactor: widthFraction,
              heightFactor: 1.0,
              child: ColoredBox(color: barColor),
            ),
          );
        },
      );
    } else if (_isIndeterminate &&
        widget.status != CarbonProgressBarStatus.finished) {
      barContent = Align(
        alignment: Alignment.centerLeft,
        child: FractionallySizedBox(
          widthFactor: 0.35,
          heightFactor: 1.0,
          child: ColoredBox(color: barColor),
        ),
      );
    } else {
      barContent = TweenAnimationBuilder<double>(
        tween: Tween<double>(begin: 0.0, end: effectiveRatio),
        duration: _reduceMotion
            ? Duration.zero
            : CarbonProgressBarStyleModifier.fillAnimationDuration,
        curve: motion.motion(
          motion.EasingName.standard,
          motion.EasingMode.productive,
        ),
        builder: (context, value, child) {
          return Align(
            alignment: Alignment.centerLeft,
            child: FractionallySizedBox(
              widthFactor: value,
              heightFactor: 1.0,
              child: ColoredBox(color: barColor),
            ),
          );
        },
      );
    }

    return Container(
      height: trackHeight,
      width: double.infinity,
      color: trackColor,
      child: barContent,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).progressBar;
    final helperColor = CarbonProgressBarStyleModifier.getHelperColor(
      context,
      widget.status,
    );

    Widget? labelWidget;
    if (!widget.hideLabel && widget.label != null && widget.label!.isNotEmpty) {
      labelWidget = Text(
        widget.label!,
        style: theme.typographyTokens
            .typeLabelDefaultMedium(context)
            .copyWith(color: tokens.colorText),
      );
    }

    Widget? helperWidget;
    if (widget.helperText != null && widget.helperText!.isNotEmpty) {
      helperWidget = Text(
        widget.helperText!,
        style: theme.typographyTokens
            .typeLabelDefaultSmall(context)
            .copyWith(color: helperColor),
      );
    }

    final trackWidget = _buildTrack(context);
    final semanticValue = widget.value != null
        ? '${((widget.value! / widget.max) * 100).round()}%'
        : 'In progress';

    if (widget.type == CarbonProgressBarType.inline) {
      return Semantics(
        label: widget.label,
        value: semanticValue,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (labelWidget != null) ...[
              labelWidget,
              SizedBox(width: tokens.spaceGap),
            ],
            Expanded(child: trackWidget),
            if (helperWidget != null) ...[
              SizedBox(width: tokens.spaceGap),
              helperWidget,
            ],
          ],
        ),
      );
    }

    return Semantics(
      label: widget.label,
      value: semanticValue,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (labelWidget != null) ...[
            labelWidget,
            SizedBox(height: tokens.spaceGap),
          ],
          trackWidget,
          if (helperWidget != null) ...[
            SizedBox(height: tokens.spaceGap),
            helperWidget,
          ],
        ],
      ),
    );
  }
}
