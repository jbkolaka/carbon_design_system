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

import 'package:flutter/widgets.dart';
import 'package:carbon_core/components/control/internal/carbon_control_state.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

/// A class that provides the border color for the CarbonCheckbox/CarbonRadioButton/CarbonSwitch based on its state and error status.
class CarbonControlBorderModifier {
  final BuildContext context;

  CarbonControlBorderModifier(this.context);

  /// Gets the border color based on the indicator state and error status.
  Color getBorderColor(
    CarbonControlState state,
    bool error,
    bool selected,
    bool _isHighContrast,
  ) {
    final colorScheme = CarbonTheme.of(context).colorScheme;
    if (error) {
      // Error
      switch (state) {
        case CarbonControlState.enabled:
          return colorScheme(context).actionNegativeEnabled;
        case CarbonControlState.disabled:
          throw StateError(
            "Color not allowed for disabled state when error is true",
          );
        case CarbonControlState.hovered:
          return colorScheme(context).actionNegativeHover;
        case CarbonControlState.pressed:
          return colorScheme(context).actionNegativePressed;
        case CarbonControlState.focused:
          return colorScheme(context).actionNegativeFocus;
        case CarbonControlState.readOnly:
          throw StateError(
            "Color not allowed for readOnly state when error is true",
          );
      }
    } else {
      // Normal
      switch (state) {
        case CarbonControlState.enabled:
          if (selected) {
            // In order to reach the a11y AAA level, the selected checkbox is black
            return _isHighContrast
                ? colorScheme(context).contentDefault
                : colorScheme(context).actionSelected;
          } else {
            return colorScheme(context).borderEmphasized;
          }
        case CarbonControlState.disabled:
          return colorScheme(context).actionDisabled;
        case CarbonControlState.hovered:
          return colorScheme(context).actionHover;
        case CarbonControlState.pressed:
          // In order to reach the a11y AAA level, the pressed checkbox is black
          return _isHighContrast
              ? colorScheme(context).contentDefault
              : colorScheme(context).actionPressed;
        case CarbonControlState.focused:
          return colorScheme(context).actionFocus;
        case CarbonControlState.readOnly:
          return colorScheme(context).actionReadOnlySecondary;
      }
    }
  }

  /// Gets the border width based on the checkbox state.
  double getBorderWidth(CarbonControlState state, bool selected, token) {
    switch (state) {
      case CarbonControlState.enabled:
        return selected
            ? token.borderWidthSelected
            : token.borderWidthUnselected;
      case CarbonControlState.disabled:
        return selected
            ? token.borderWidthSelected
            : token.borderWidthUnselected;
      case CarbonControlState.hovered:
        return selected
            ? token.borderWidthSelectedHover
            : token.borderWidthUnselectedHover;
      case CarbonControlState.pressed:
        return selected
            ? token.borderWidthSelectedPressed
            : token.borderWidthUnselectedPressed;
      case CarbonControlState.focused:
        return selected
            ? token.borderWidthSelectedFocus
            : token.borderWidthUnselectedFocus;
      case CarbonControlState.readOnly:
        return selected
            ? token.borderWidthSelected
            : token.borderWidthUnselected;
    }
  }

  /// Gets the border radius based on the checkbox.
  double getBorderRadius(dynamic token) {
    return token;
  }
}
