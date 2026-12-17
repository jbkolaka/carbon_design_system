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
import 'package:carbon_core/components/pin_code_input/internal/carbon_pin_code_input_control_state.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

/// A class that provides the border color for the CarbonPinCodeInput based on its state and selection
class CarbonPinCodeInputBorderModifier {
  final BuildContext context;

  CarbonPinCodeInputBorderModifier(this.context);

  /// Gets the borderSide based on the pin code input state and whether it is selected
  Border getPinCodeBorder(
    CarbonPinCodeInputControlState state, [
    bool isError = false,
    bool? isOutlined,
  ]) {
    switch (state) {
      case CarbonPinCodeInputControlState.enabled:
        return Border(
          bottom: getPinCodeBorderSideByState(state, isError),
          top: !isOutlined!
              ? BorderSide.none
              : getPinCodeBorderSideByState(state, isError),
          left: !isOutlined
              ? BorderSide.none
              : getPinCodeBorderSideByState(state, isError),
          right: !isOutlined
              ? BorderSide.none
              : getPinCodeBorderSideByState(state, isError),
        );
      case CarbonPinCodeInputControlState.hovered:
        return Border(
          bottom: getPinCodeBorderSideByState(state, isError),
          top: !isOutlined!
              ? BorderSide.none
              : getPinCodeBorderSideByState(state, isError),
          left: !isOutlined
              ? BorderSide.none
              : getPinCodeBorderSideByState(state, isError),
          right: !isOutlined
              ? BorderSide.none
              : getPinCodeBorderSideByState(state, isError),
        );
      case CarbonPinCodeInputControlState.focused:
        return Border(
          bottom: getPinCodeBorderSideByState(state, isError),
          top: !isOutlined!
              ? BorderSide.none
              : getPinCodeBorderSideByState(state, isError),
          left: !isOutlined
              ? BorderSide.none
              : getPinCodeBorderSideByState(state, isError),
          right: !isOutlined
              ? BorderSide.none
              : getPinCodeBorderSideByState(state, isError),
        );
    }
  }

  /// Returns a [BorderSide] based on the given [CarbonPinCodeInputControlState].
  ///
  /// Uses [CarbonTheme] to pick the border color and width for each state for PinCodeInput
  BorderSide getPinCodeBorderSideByState(
    CarbonPinCodeInputControlState state,
    bool isError,
  ) {
    final textInputToken = CarbonTheme.of(context)
        .componentsTokens(context)
        .textInput;
    final colorToken = CarbonTheme.of(context).colorScheme(context);

    switch (state) {
      case CarbonPinCodeInputControlState.enabled:
        return isError
            ? BorderSide(
                color: colorToken.actionNegativeEnabled,
                width: textInputToken.borderWidthDefault,
              )
            : BorderSide(
                color: textInputToken.colorBorderEnabled,
                width: textInputToken.borderWidthDefault,
              );
      case CarbonPinCodeInputControlState.hovered:
        return isError
            ? BorderSide(
                color: colorToken.actionNegativeEnabled,
                width: textInputToken.borderWidthDefault,
              )
            : BorderSide(
                color: textInputToken.colorBorderHover,
                width: textInputToken.borderWidthDefault,
              );
      case CarbonPinCodeInputControlState.focused:
        return isError
            ? BorderSide(
                color: colorToken.actionNegativeEnabled,
                width: textInputToken.borderWidthDefault,
              )
            : BorderSide(
                color: textInputToken.colorBorderFocus,
                width: textInputToken.borderWidthFocus,
              );
    }
  }
}
