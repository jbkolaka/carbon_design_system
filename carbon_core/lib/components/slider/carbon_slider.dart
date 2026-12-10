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

/// {@category Slider}
library;

import 'package:carbon_core/components/slider/internal/carbon_slider_style_modifier.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Carbon Slider allowing continuous or discrete value selection with an
/// optional companion numeric input and validation states.
class CarbonSlider extends StatefulWidget {
  const CarbonSlider({
    super.key,
    required this.value,
    this.min = 0.0,
    this.max = 100.0,
    this.step = 1.0,
    this.label,
    this.hideLabel = false,
    this.hideTextInput = false,
    this.minLabel,
    this.maxLabel,
    this.enabled = true,
    this.readOnly = false,
    this.invalid = false,
    this.invalidText,
    this.warn = false,
    this.warnText,
    this.onChange,
    this.onChangeEnd,
    this.formatLabel,
  }) : assert(max > min, 'max must be greater than min');

  final double value;
  final double min;
  final double max;
  final double step;
  final String? label;
  final bool hideLabel;
  final bool hideTextInput;
  final String? minLabel;
  final String? maxLabel;
  final bool enabled;
  final bool readOnly;
  final bool invalid;
  final String? invalidText;
  final bool warn;
  final String? warnText;
  final ValueChanged<double>? onChange;
  final ValueChanged<double>? onChangeEnd;
  final String Function(double value)? formatLabel;

  @override
  State<CarbonSlider> createState() => _CarbonSliderState();
}

class _CarbonSliderState extends State<CarbonSlider> {
  late double _currentValue;
  late TextEditingController _textController;
  final FocusNode _thumbFocusNode = FocusNode();
  final FocusNode _inputFocusNode = FocusNode();
  bool _isThumbFocused = false;
  bool _isInputFocused = false;

  @override
  void initState() {
    super.initState();
    _currentValue = widget.value.clamp(widget.min, widget.max);
    _textController = TextEditingController(text: _formatValue(_currentValue));

    _thumbFocusNode.addListener(() {
      if (mounted) setState(() => _isThumbFocused = _thumbFocusNode.hasFocus);
    });
    _inputFocusNode.addListener(() {
      if (mounted) {
        setState(() => _isInputFocused = _inputFocusNode.hasFocus);
        if (!_inputFocusNode.hasFocus) {
          widget.onChangeEnd?.call(_currentValue);
        }
      }
    });
  }

  @override
  void didUpdateWidget(covariant CarbonSlider oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value) {
      _currentValue = widget.value.clamp(widget.min, widget.max);
      if (!_inputFocusNode.hasFocus) {
        _textController.text = _formatValue(_currentValue);
      }
    }
  }

  @override
  void dispose() {
    _textController.dispose();
    _thumbFocusNode.dispose();
    _inputFocusNode.dispose();
    super.dispose();
  }

  String _formatValue(double val) {
    if (widget.formatLabel != null) return widget.formatLabel!(val);
    if (val == val.roundToDouble()) return val.toInt().toString();
    return val.toStringAsFixed(1);
  }

  double _snapToStep(double rawVal) {
    final step = widget.step;
    if (step <= 0) return rawVal.clamp(widget.min, widget.max);
    final stepped = (rawVal / step).round() * step;
    return stepped.clamp(widget.min, widget.max);
  }

  void _updateValue(double newValue, {bool fromDrag = false}) {
    final snapped = _snapToStep(newValue);
    if (snapped != _currentValue) {
      setState(() {
        _currentValue = snapped;
        if (fromDrag) {
          _textController.text = _formatValue(snapped);
        }
      });
      widget.onChange?.call(snapped);
    }
  }

  void _handleDrag(Offset localPosition, double trackWidth) {
    if (trackWidth <= 0) return;
    final ratio = (localPosition.dx / trackWidth).clamp(0.0, 1.0);
    final rawVal = widget.min + ratio * (widget.max - widget.min);
    _updateValue(rawVal, fromDrag: true);
  }

  void _handleInputSubmitted(String text) {
    final parsed = double.tryParse(text);
    if (parsed != null) {
      _updateValue(parsed);
      widget.onChangeEnd?.call(_currentValue);
    } else {
      _textController.text = _formatValue(_currentValue);
    }
  }

  void _handleKey(KeyEvent event) {
    if (event is! KeyDownEvent) return;
    if (event.logicalKey == LogicalKeyboardKey.arrowLeft ||
        event.logicalKey == LogicalKeyboardKey.arrowDown) {
      _updateValue(_currentValue - widget.step);
      widget.onChangeEnd?.call(_currentValue);
    } else if (event.logicalKey == LogicalKeyboardKey.arrowRight ||
        event.logicalKey == LogicalKeyboardKey.arrowUp) {
      _updateValue(_currentValue + widget.step);
      widget.onChangeEnd?.call(_currentValue);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).slider;
    final colors = theme.colorScheme(context);
    final space = theme.spaceScheme(context);
    final isEnabled = widget.enabled && !widget.readOnly;
    final isVisualDisabled = !widget.enabled;

    final activeColor = CarbonSliderStyleModifier.getActiveColor(
      context,
      disabled: isVisualDisabled,
      invalid: widget.invalid,
      warn: widget.warn,
    );
    final ratio = ((_currentValue - widget.min) / (widget.max - widget.min))
        .clamp(0.0, 1.0);

    final statusMessage = widget.invalid
        ? widget.invalidText
        : (widget.warn ? widget.warnText : null);
    final statusColor = widget.invalid
        ? colors.supportError
        : (widget.warn ? colors.supportWarning : colors.textSecondary);

    final sliderTrack = LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        return GestureDetector(
          onHorizontalDragDown: isEnabled
              ? (d) {
                  _thumbFocusNode.requestFocus();
                  _handleDrag(d.localPosition, width);
                }
              : null,
          onHorizontalDragUpdate: isEnabled
              ? (d) => _handleDrag(d.localPosition, width)
              : null,
          onHorizontalDragEnd: isEnabled
              ? (_) => widget.onChangeEnd?.call(_currentValue)
              : null,
          behavior: HitTestBehavior.opaque,
          child: SizedBox(
            height: 32.0,
            child: Stack(
              alignment: Alignment.centerLeft,
              children: [
                Container(
                  height: tokens.sizeTrackHeight,
                  width: width,
                  color: tokens.colorTrack,
                ),
                Container(
                  height: tokens.sizeTrackHeight,
                  width: width * ratio,
                  color: activeColor,
                ),
                Positioned(
                  left: (width * ratio - tokens.sizeThumb / 2).clamp(
                    0.0,
                    (width - tokens.sizeThumb).clamp(0.0, double.infinity),
                  ),
                  child: KeyboardListener(
                    focusNode: _thumbFocusNode,
                    onKeyEvent: isEnabled ? _handleKey : null,
                    child: Container(
                      width: tokens.sizeThumb,
                      height: tokens.sizeThumb,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: activeColor,
                        border: _isThumbFocused
                            ? Border.all(color: colors.focus, width: 2.0)
                            : null,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );

    final companionInput = Container(
      width: 64.0,
      height: 40.0,
      decoration: BoxDecoration(
        color: isVisualDisabled
            ? colors.field01.withValues(alpha: 0.5)
            : colors.field01,
        border: Border.all(
          color: CarbonSliderStyleModifier.getInputBorderColor(
            context,
            focused: _isInputFocused,
            invalid: widget.invalid,
            warn: widget.warn,
          ),
          width: _isInputFocused ? 2.0 : 1.0,
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      alignment: Alignment.center,
      child: TextField(
        controller: _textController,
        focusNode: _inputFocusNode,
        enabled: isEnabled,
        readOnly: widget.readOnly,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        textAlign: TextAlign.center,
        style: theme.typographyTokens
            .typeBodyDefaultMedium(context)
            .copyWith(
              color: isVisualDisabled ? colors.textDisabled : tokens.colorText,
            ),
        cursorColor: colors.focus,
        decoration: const InputDecoration(
          border: InputBorder.none,
          isDense: true,
          contentPadding: EdgeInsets.zero,
        ),
        onSubmitted: _handleInputSubmitted,
      ),
    );

    final minText = widget.minLabel ?? _formatValue(widget.min);
    final maxText = widget.maxLabel ?? _formatValue(widget.max);

    return Semantics(
      slider: true,
      label: widget.label,
      value: _formatValue(_currentValue),
      enabled: isEnabled,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (!widget.hideLabel &&
              widget.label != null &&
              widget.label!.isNotEmpty) ...[
            Text(
              widget.label!,
              style: theme.typographyTokens
                  .typeLabelDefaultSmall(context)
                  .copyWith(
                    color: isVisualDisabled
                        ? colors.textDisabled
                        : colors.textSecondary,
                  ),
            ),
            SizedBox(height: space.fixedExtraSmall),
          ],
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                minText,
                style: theme.typographyTokens
                    .typeLabelDefaultSmall(context)
                    .copyWith(
                      color: isVisualDisabled
                          ? colors.textDisabled
                          : colors.textSecondary,
                    ),
              ),
              SizedBox(width: space.fixedSmall),
              Expanded(child: sliderTrack),
              SizedBox(width: space.fixedSmall),
              Text(
                maxText,
                style: theme.typographyTokens
                    .typeLabelDefaultSmall(context)
                    .copyWith(
                      color: isVisualDisabled
                          ? colors.textDisabled
                          : colors.textSecondary,
                    ),
              ),
              if (!widget.hideTextInput) ...[
                SizedBox(width: space.fixedMedium),
                companionInput,
              ],
            ],
          ),
          if (statusMessage != null && statusMessage.isNotEmpty) ...[
            SizedBox(height: space.fixedTwoExtraSmall),
            Text(
              statusMessage,
              style: theme.typographyTokens
                  .typeLabelDefaultSmall(context)
                  .copyWith(
                    color: isVisualDisabled ? colors.textDisabled : statusColor,
                  ),
            ),
          ],
        ],
      ),
    );
  }
}
