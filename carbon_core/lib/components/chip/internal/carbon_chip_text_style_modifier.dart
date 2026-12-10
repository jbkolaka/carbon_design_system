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

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:carbon_core/components/chip/internal/carbon_chip_control_state.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

class CarbonChipControlTextColorModifier {
  final BuildContext context;

  CarbonChipControlTextColorModifier(this.context);

  /// Returns the text color based on chip state and selection
  Color? getTextColor(
    CarbonChipControlState state,
    bool isHighContrast, [
    bool isSelected = false,
  ]) {
    final chipToken = CarbonTheme.of(context).componentsTokens(context).chip;
    final highContrastColor = CarbonTheme.of(context)
        .colorScheme(context)
        .contentDefault;

    if (isSelected) {
      switch (state) {
        case CarbonChipControlState.enabled:
          // In order to reach the a11y AAA level, the text of selected chip is black
          return isHighContrast
              ? highContrastColor
              : chipToken.colorContentSelectedEnabled;
        case CarbonChipControlState.disabled:
          return chipToken.colorContentSelectedDisabled;
        case CarbonChipControlState.hovered:
          return chipToken.colorContentSelectedHover;
        case CarbonChipControlState.pressed:
          return chipToken.colorContentSelectedPressed;
        case CarbonChipControlState.focused:
          return chipToken.colorContentSelectedFocus;
      }
    } else {
      switch (state) {
        case CarbonChipControlState.enabled:
          // In order to reach the a11y AAA level, the text of chip is black
          return isHighContrast
              ? highContrastColor
              : chipToken.colorContentUnselectedEnabled;
        case CarbonChipControlState.disabled:
          return chipToken.colorContentUnselectedDisabled;
        case CarbonChipControlState.hovered:
          return chipToken.colorContentUnselectedHover;
        case CarbonChipControlState.pressed:
          return chipToken.colorContentUnselectedPressed;
        case CarbonChipControlState.focused:
          return chipToken.colorContentUnselectedFocus;
      }
    }
  }
}
