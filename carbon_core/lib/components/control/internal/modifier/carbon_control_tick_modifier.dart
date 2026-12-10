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

/// A class that provides the tick color for the CarbonCheckbox/CarbonRadioButton/CarbonSwitch based on its state and error status.
class CarbonControlTickModifier {
  final BuildContext context;

  CarbonControlTickModifier(this.context);

  /// Gets the tick color based on the control state and error status.
  Color getTickColor(
    CarbonControlState state,
    bool error,
    bool _isHighContrast,
  ) {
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
          // In order to reach the a11y AAA level, the selected checkbox is black
          return _isHighContrast
              ? colorsScheme(context).contentDefault
              : colorsScheme(context).actionSelected;
        case CarbonControlState.disabled:
          return colorsScheme(context)
              .actionDisabled; // Color for disabled state
        case CarbonControlState.hovered:
          return colorsScheme(context).actionHover; // Color for hovered state
        case CarbonControlState.pressed:
          // In order to reach the a11y AAA level, the pressed checkbox is black
          return _isHighContrast
              ? colorsScheme(context).contentDefault
              : colorsScheme(context).actionPressed;
        case CarbonControlState.focused:
          return colorsScheme(context).actionFocus; // Color for focused state
        case CarbonControlState.readOnly:
          return colorsScheme(context)
              .actionReadOnlyPrimary; // Color for disabled state
      }
    }
  }

  Color getTickSwitchColor(
    CarbonControlState state,
    bool selected,
    bool _isHighContrast,
  ) {
    final switchTokens = CarbonTheme.of(context)
        .componentsTokens(context)
        .switchButton;
    final colorScheme = CarbonTheme.of(context).colorScheme(context);

    switch (state) {
      case CarbonControlState.enabled:
        // In order to reach the a11y AAA level, the selected switch is black
        return _isHighContrast
            ? colorScheme.contentDefault
            : switchTokens.colorCheck;
      case CarbonControlState.hovered:
        // In order to reach the a11y AAA level, the selected switch is black
        return _isHighContrast
            ? colorScheme.contentDefault
            : switchTokens.colorCheck;
      case CarbonControlState.focused:
        // In order to reach the a11y AAA level, the selected switch is black
        return _isHighContrast
            ? colorScheme.contentDefault
            : switchTokens.colorCheck;
      case CarbonControlState.pressed:
        // In order to reach the a11y AAA level, the selected switch is black
        return _isHighContrast
            ? colorScheme.contentDefault
            : switchTokens.colorCheck;
      case CarbonControlState.disabled:
        return colorScheme.actionDisabled;
      case CarbonControlState.readOnly:
        return colorScheme.actionReadOnlyPrimary;
    }
  }

  Color? getBackgroundSwitchColor(
    CarbonControlState state,
    bool selected,
    bool _isHighContrast,
  ) {
    final switchTokens = CarbonTheme.of(context)
        .componentsTokens(context)
        .switchButton;
    final colorScheme = CarbonTheme.of(context).colorScheme(context);

    switch (state) {
      case CarbonControlState.enabled:
        if (selected) {
          // In order to reach the a11y AAA level, the selected switch is black
          return _isHighContrast
              ? colorScheme.contentDefault
              : switchTokens.colorTrackSelected;
        } else {
          return switchTokens.colorTrackUnselected;
        }
      case CarbonControlState.hovered:
        if (selected) {
          // In order to reach the a11y AAA level, the selected switch is black
          return _isHighContrast
              ? colorScheme.contentDefault
              : switchTokens.colorTrackSelectedInteraction;
        } else {
          return switchTokens.colorTrackUnselectedInteraction;
        }
      case CarbonControlState.focused:
        if (selected) {
          // In order to reach the a11y AAA level, the selected switch is black
          return _isHighContrast
              ? colorScheme.contentDefault
              : switchTokens.colorTrackSelectedInteraction;
        } else {
          return switchTokens.colorTrackUnselectedInteraction;
        }
      case CarbonControlState.pressed:
        if (selected) {
          // In order to reach the a11y AAA level, the selected switch is black
          return _isHighContrast
              ? colorScheme.contentDefault
              : switchTokens.colorTrackSelectedInteraction;
        } else {
          return switchTokens.colorTrackUnselectedInteraction;
        }
      case CarbonControlState.disabled:
        return colorScheme.actionDisabled;
      case CarbonControlState.readOnly:
        return colorScheme.actionReadOnlySecondary;
    }
  }

  /// Gets the tick color based on the control state and error status.
  Color getIconErrorColor(CarbonControlState state) {
    final colorsScheme = CarbonTheme.of(context).colorScheme;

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
  }
}
