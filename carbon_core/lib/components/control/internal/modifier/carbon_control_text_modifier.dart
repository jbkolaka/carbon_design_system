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

import 'package:material_ui/material_ui.dart';
import 'package:carbon_core/components/control/internal/carbon_control_state.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

/// A class that provides the tick color for the CarbonCheckbox/CarbonRadioButton/CarbonSwitch based on its state and error status.
class CarbonControlTextModifier {
  final BuildContext context;

  CarbonControlTextModifier(this.context);

  /// Gets the text color based on the control state and error status.
  Color getTextColor(CarbonControlState state, bool error) {
    final colorsScheme = CarbonTheme.of(context).colorScheme;

    if (error) {
      switch (state) {
        case CarbonControlState.enabled:
          return colorsScheme(context)
              .actionNegativeEnabled; // Color for enabled state with error
        case CarbonControlState.disabled:
          throw StateError(
            "Color not allowed for disabled state when error is true",
          ); // Handle disabled state
        case CarbonControlState.hovered:
          return colorsScheme(context)
              .actionNegativeHover; // Color for hovered state with error
        case CarbonControlState.pressed:
          return colorsScheme(context)
              .actionNegativePressed; // Color for pressed state with error
        case CarbonControlState.focused:
          return colorsScheme(context)
              .actionNegativeFocus; // Color for focused state with error
        case CarbonControlState.readOnly:
          throw StateError(
            "Color not allowed for readOnly state when error is true",
          ); // Handle readOnly state
      }
    } else {
      switch (state) {
        case CarbonControlState.enabled:
          return colorsScheme(context)
              .contentDefault; // Color for selected state
        case CarbonControlState.disabled:
          return colorsScheme(context)
              .contentDisabled; // Color for disabled state
        case CarbonControlState.hovered:
          return colorsScheme(context)
              .contentDefault; // Color for hovered state
        case CarbonControlState.pressed:
          return colorsScheme(context)
              .contentDefault; // Color for pressed state
        case CarbonControlState.focused:
          return colorsScheme(context)
              .contentDefault; // Color for focused state
        case CarbonControlState.readOnly:
          return colorsScheme(context)
              .contentDefault; // Color for readOnly state
      }
    }
  }

  /// Gets the helper text color based on the control state status.
  Color getDescriptionTextColor(CarbonControlState state) {
    final colorsScheme = CarbonTheme.of(context).colorScheme;

    switch (state) {
      case CarbonControlState.enabled:
        return colorsScheme(context).contentMuted; // Color for selected state
      case CarbonControlState.disabled:
        return colorsScheme(context)
            .contentDisabled; // Color for disabled state
      case CarbonControlState.hovered:
        return colorsScheme(context).contentMuted; // Color for hovered state
      case CarbonControlState.pressed:
        return colorsScheme(context).contentMuted; // Color for pressed state
      case CarbonControlState.focused:
        return colorsScheme(context).contentMuted; // Color for focused state
      case CarbonControlState.readOnly:
        return colorsScheme(context).contentMuted; // Color for readOnly state
    }
  }

  /// Gets the extra label text color based on the control state status.
  Color getExtraLabelTextColor(CarbonControlState state) {
    final colorsScheme = CarbonTheme.of(context).colorScheme;

    switch (state) {
      case CarbonControlState.enabled:
        return colorsScheme(context).contentDefault; // Color for selected state
      case CarbonControlState.disabled:
        return colorsScheme(context)
            .contentDisabled; // Color for disabled state
      case CarbonControlState.hovered:
        return colorsScheme(context).contentDefault; // Color for hovered state
      case CarbonControlState.pressed:
        return colorsScheme(context).contentDefault; // Color for pressed state
      case CarbonControlState.focused:
        return colorsScheme(context).contentDefault; // Color for focused state
      case CarbonControlState.readOnly:
        return colorsScheme(context).contentDefault; // Color for readOnly state
    }
  }

  /// Gets the text color based on the control state and error status.
  Color getErrorMessageTextColor(CarbonControlState state) {
    final colorsScheme = CarbonTheme.of(context).colorScheme;

    switch (state) {
      case CarbonControlState.enabled:
        return colorsScheme(context)
            .contentStatusNegative; // Color for enabled state with error
      case CarbonControlState.disabled:
        throw StateError(
          "Color not allowed for disabled state when error is true",
        ); // Handle disabled state
      case CarbonControlState.hovered:
        return colorsScheme(context)
            .contentStatusNegative; // Color for hovered state with error
      case CarbonControlState.pressed:
        return colorsScheme(context)
            .contentStatusNegative; // Color for pressed state with error
      case CarbonControlState.focused:
        return colorsScheme(context)
            .contentStatusNegative; // Color for focused state with error
      case CarbonControlState.readOnly:
        throw StateError(
          "Color not allowed for readOnly state when error is true",
        ); // Handle readOnly state
    }
  }
}
