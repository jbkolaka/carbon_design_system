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
/// {@category PIN code input}
library;

import 'package:material_ui/material_ui.dart';
import 'package:carbon_core/components/form_input/internal/modifier/carbon_form_input_border_modifier.dart';
import 'package:carbon_core/components/pin_code_input/internal/modifier/carbon_pin_code_input_background_modifier.dart';
import 'package:carbon_core/components/pin_code_input/internal/modifier/carbon_pin_code_input_border_modifier.dart';
import 'package:carbon_core/components/pin_code_input/internal/modifier/carbon_pin_code_input_text_color_modifier.dart';
import 'package:carbon_core/components/pin_code_input/internal/carbon_pin_code_input_control_state.dart';
import 'package:carbon_core/components/pin_code_input/carbon_pin_code_input.dart';
import 'package:carbon_core/components/skeleton/internal/carbon_skeleton_layout.dart';
import 'package:carbon_global_raw_tokens/motion_raw_tokens.dart' as motion;
import 'package:carbon_theme_contract/carbon_theme.dart';

/// [Carbon Pin Code Input guidelines](https://unified-design-system.orange.com/472794e18/p/9767bc-pin-code-input-v1)
///
/// Visual decoration configuration for each digit cell in an [CarbonPinCodeInput].
///
/// Parameters:
/// - [hintText]: Placeholder shown in an empty, unfocused cell (e.g. `"-"`).
/// - [hiddenCharacter]: When `true` (default), filled cells show `●` instead of
///   the actual character.
/// - [isOutlined]: `false` (default) for a filled style, `true` for outlined.
/// - [constrainedMaxWidth]: When `true`, cells are capped to the design-token
///   maximum width. Defaults to `false`.
/// - [keyboardType]: Keyboard variant for the cells. Defaults to
///   [CarbonPinCodeInputKeyboardType.numeric].
///
class CarbonDigitInputDecoration {
  final String? hintText;
  final bool hiddenCharacter;
  final bool isOutlined;
  final bool constrainedMaxWidth;
  final CarbonPinCodeInputKeyboardType keyboardType;

  const CarbonDigitInputDecoration({
    this.hintText,
    this.hiddenCharacter = true,
    this.isOutlined = false,
    this.constrainedMaxWidth = false,
    this.keyboardType = CarbonPinCodeInputKeyboardType.numeric,
  });
}

/// A purely visual widget that renders a single digit cell of a PIN code input.
///
/// Keyboard input is handled entirely by the parent [CarbonPinCodeInput] via a
/// single hidden [TextField]; [displayValue] is simply passed down for rendering.
///
/// ## Visual states
///
/// | Condition | Content shown |
/// |---|---|
/// | Not focused, empty | Hint placeholder |
/// | Not focused, filled | Value (`●` when `hiddenCharacter` is `true`) |
/// | Focused, empty | Blinking cursor |
/// | Focused, filled — normal mode | Blinking cursor only |
/// | Focused, filled — accessibility mode | Value **+** blinking cursor |
///
/// The last row applies when [isAccessibilityActive] is `true`, giving
/// assistive-technology users a clear indicator that the cell is selected even
/// after it has been filled.
///
/// ## Example
///
/// ```dart
/// // Typically created by CarbonPinCodeInput — shown here for illustration.
/// CarbonDigitInput(
///   index: 0,
///   isFocused: true,
///   displayValue: '3',
///   isAccessibilityActive: false,
///   digitInputDecoration: CarbonDigitInputDecoration(
///     hintText: '-',
///     hiddenCharacter: true,
///   ),
/// )
/// ```
///
/// Parameters:
/// - [index]: Zero-based position of this cell in the PIN sequence.
/// - [isError]: When `true`, the cell adopts the error visual style.
/// - [isFocused]: Whether this cell is the currently active position.
/// - [displayValue]: Character to display; empty string when the cell is empty.
/// - [digitInputDecoration]: Decoration options (hint, masking, style, …).
/// - [skeleton]: Whether to display a skeleton in place of the digit input.
///
class CarbonDigitInput extends StatefulWidget {
  final int index;
  final bool isError;
  final CarbonDigitInputDecoration? digitInputDecoration;
  final bool isFocused;
  final String displayValue;
  final bool skeleton;

  const CarbonDigitInput({
    super.key,
    required this.index,
    this.isError = false,
    this.digitInputDecoration,
    this.isFocused = false,
    this.displayValue = '',
    this.skeleton = false,
  });

  @override
  State<CarbonDigitInput> createState() => _CarbonDigitInputState();
}

class _CarbonDigitInputState extends State<CarbonDigitInput>
    with SingleTickerProviderStateMixin {
  bool _isHovered = false;

  /// Drives the blinking cursor animation (530 ms, repeating).
  late final AnimationController _cursorBlink;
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
    _cursorBlink = AnimationController(
      vsync: this,
      duration: motion.durationSlow01,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reduceMotion = _shouldDisableAnimations();
    _syncCursorAnimation();
  }

  @override
  void didUpdateWidget(CarbonDigitInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncCursorAnimation();
  }

  void _syncCursorAnimation() {
    if (widget.isFocused && !_reduceMotion) {
      if (!_cursorBlink.isAnimating) _cursorBlink.repeat(reverse: true);
    } else {
      if (_cursorBlink.isAnimating) _cursorBlink.stop();
      _cursorBlink.value = widget.isFocused ? 1.0 : 0.0;
    }
  }

  @override
  void dispose() {
    _cursorBlink.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pinCodeToken = CarbonTheme.of(context)
        .componentsTokens(context)
        .pinCodeInput;
    final textInputToken = CarbonTheme.of(context)
        .componentsTokens(context)
        .textInput;
    final backgroundModifier = CarbonPinCodeInputBackgroundColorModifier(
      context,
    );
    final borderModifier = CarbonPinCodeInputBorderModifier(context);
    final formBorderModifier = CarbonFormFieldsBorderModifier(context);
    final theme = CarbonTheme.of(context);
    final cursorColorModifier = CarbonPinCodeInputTextColorModifier(context);

    final isOutlined = widget.digitInputDecoration?.isOutlined ?? false;
    final hiddenCharacter =
        widget.digitInputDecoration?.hiddenCharacter ?? true;

    final state = CarbonPinCodeInputControlStateDeterminer(
      isFocused: widget.isFocused,
      isHovered: _isHovered,
    ).determineControlState();

    // Show hint only when the cell is empty and not focused.
    final showHint = widget.displayValue.isEmpty && !widget.isFocused;

    // Mask filled value with a bullet when hiddenCharacter is enabled.
    final displayText = widget.displayValue.isNotEmpty
        ? (hiddenCharacter ? '●' : widget.displayValue)
        : '';

    // Show cursor whenever the cell is focused.
    final showCursor = widget.isFocused;

    // show value + cursor together on a focused filled
    // cell
    final showValueWithCursor = showCursor && widget.displayValue.isNotEmpty;
    final cursorColor = cursorColorModifier.getPinCodeCursorColor(
      widget.isError,
    );
    final cursorHeight = theme.fontTokens.lineHeightLabelLarge;

    // Builds the animated blinking cursor.
    Widget buildCursor() => AnimatedBuilder(
      animation: _cursorBlink,
      builder: (context, _) => Opacity(
        opacity: _cursorBlink.value,
        child: Container(width: 2, height: cursorHeight, color: cursorColor),
      ),
    );

    return CarbonSkeletonLayout(
      visible: widget.skeleton,
      hasSecurityMargin: false,
      content: (context) => ExcludeSemantics(
        child: MouseRegion(
          onEnter: (_) {
            if (mounted) setState(() => _isHovered = true);
          },
          onExit: (_) {
            if (mounted) setState(() => _isHovered = false);
          },
          child: Container(
            height: textInputToken.sizeMinHeight,
            constraints: BoxConstraints(
              maxWidth: pinCodeToken.sizeMaxWidthDigitInput,
              minWidth: pinCodeToken.sizeMinWidthDigitInput,
            ),
            decoration: BoxDecoration(
              color: backgroundModifier.getPinCodeBackgroundColor(
                state,
                widget.isError,
                isOutlined,
              ),
              border: borderModifier.getPinCodeBorder(
                state,
                widget.isError,
                isOutlined,
              ),
              borderRadius: formBorderModifier.getBorderRadius(context),
            ),
            child: Center(
              child: showValueWithCursor
                  // Accessibility + focused + filled: value and cursor side-by-side.
                  ? Row(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          displayText,
                          style: theme.typographyTokens
                              .typeLabelModerateLarge(context)
                              .copyWith(
                                color: theme
                                    .colorScheme(context)
                                    .contentDefault,
                              ),
                          textAlign: TextAlign.center,
                          maxLines: 1,
                        ),
                        buildCursor(),
                      ],
                    )
                  // Focused: cursor only.
                  : showCursor
                  ? buildCursor()
                  // Not focused, empty: hint placeholder.
                  : showHint && widget.digitInputDecoration?.hintText != null
                  ? Text(
                      widget.digitInputDecoration!.hintText!,
                      style: theme.typographyTokens
                          .typeLabelDefaultLarge(context)
                          .copyWith(
                            color: theme.colorScheme(context).contentMuted,
                          ),
                      textAlign: TextAlign.center,
                      maxLines: 1,
                    )
                  // Not focused, filled: masked or plain value.
                  : Text(
                      displayText,
                      style: theme.typographyTokens
                          .typeLabelDefaultLarge(context)
                          .copyWith(
                            color: theme.colorScheme(context).contentDefault,
                          ),
                      textAlign: TextAlign.center,
                      maxLines: 1,
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
