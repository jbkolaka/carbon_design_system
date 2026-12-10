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
import 'package:carbon_global_raw_tokens/color_raw_tokens.dart';
import 'package:carbon_core/components/control/internal/carbon_control_item_state.dart';
import 'package:carbon_core/components/control/internal/carbon_control_state.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

/// A class that provides the background color for the CarbonCheckbox/CarbonRadioButton/CarbonSwitch based on its state.
class CarbonControlBackgroundModifier {
  final BuildContext context;

  CarbonControlBackgroundModifier(this.context);

  /// Gets the background color based on the control state.
  Color? getBackgroundColor(dynamic state) {
    final controlListItem = CarbonTheme.of(context)
        .componentsTokens(context)
        .controlListItem;
    final transparent = ColorRawTokens.transparent;
    switch (state) {
      case CarbonControlState.hovered:
        return controlListItem.colorBgHover;
      case CarbonControlState.pressed:
        return controlListItem.colorBgPressed;
      case CarbonControlState.disabled:
        return transparent;
      case CarbonControlState.enabled:
        return transparent;
      default:
        return transparent;
    }
  }

  /// Gets the background color based on the control state.
  Color? getBackgroundItemColor(dynamic state) {
    final controlListItem = CarbonTheme.of(context)
        .componentsTokens(context)
        .controlListItem;
    final transparent = ColorRawTokens.transparent;
    switch (state) {
      case CarbonControlItemState.hovered:
        return controlListItem.colorBgHover;
      case CarbonControlItemState.pressed:
        return controlListItem.colorBgPressed;
      case CarbonControlItemState.disabled:
        return transparent;
      case CarbonControlItemState.enabled:
        return transparent;
      case CarbonControlItemState.readOnly:
        return transparent;
      default:
        return transparent;
    }
  }
}
