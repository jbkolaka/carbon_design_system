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
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:carbon_core/components/pin_code_input/internal/carbon_pin_code_input_control_state.dart';

/// Used to apply the right background color associated to the state
class CarbonPinCodeInputBackgroundColorModifier {
  final BuildContext context;

  CarbonPinCodeInputBackgroundColorModifier(this.context);

  Color? getPinCodeBackgroundColor(
    CarbonPinCodeInputControlState state, [
    bool isError = false,
    bool? isOutlined,
  ]) {
    final theme = CarbonTheme.of(context);
    final error = isError == true;

    if (error) {
      // Error
      switch (state) {
        case CarbonPinCodeInputControlState.enabled:
        case CarbonPinCodeInputControlState.hovered:
        case CarbonPinCodeInputControlState.focused:
          return !isOutlined!
              ? theme.colorScheme(context).surfaceStatusNegativeMuted
              : null;
      }
    } else {
      switch (state) {
        case CarbonPinCodeInputControlState.enabled:
          return !isOutlined!
              ? theme.colorScheme(context).actionSupportEnabled
              : null;
        case CarbonPinCodeInputControlState.hovered:
          return theme.colorScheme(context).actionSupportHover;
        case CarbonPinCodeInputControlState.focused:
          return !isOutlined!
              ? theme.colorScheme(context).actionSupportPressed
              : null;
      }
    }
  }
}
