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

class CarbonChipControlIconColorModifier {
  final BuildContext context;

  CarbonChipControlIconColorModifier(this.context);

  /// Returns the icon color based on chip state and selection
  Color getIconColor(
    CarbonChipControlState state,
    bool isHighContrast, [
    bool isSelected = false,
  ]) {
    final chipToken = CarbonTheme.of(context).componentsTokens(context).chip;
    final highContrastColor = CarbonTheme.of(context)
        .colorScheme(context)
        .contentDefault;

    // Assuming selected icon color == tick color
    switch (state) {
      case CarbonChipControlState.enabled:
        // In order to reach the a11y AAA level, the selected icon chip is black
        return isSelected
            ? (isHighContrast
                  ? highContrastColor
                  : chipToken.colorContentSelectedEnabled)
            : chipToken.colorContentUnselectedEnabled;
      case CarbonChipControlState.disabled:
        return isSelected
            ? chipToken.colorContentSelectedDisabled
            : chipToken.colorContentUnselectedDisabled;
      case CarbonChipControlState.hovered:
        return isSelected
            ? chipToken.colorContentSelectedHover
            : chipToken.colorContentUnselectedHover;
      case CarbonChipControlState.pressed:
        return isSelected
            ? chipToken.colorContentSelectedPressed
            : chipToken.colorContentUnselectedPressed;
      case CarbonChipControlState.focused:
        return isSelected
            ? chipToken.colorContentSelectedFocus
            : chipToken.colorContentUnselectedFocus;
    }
  }

  /// Returns the tick color (always used when selected)
  Color getTickColor(CarbonChipControlState state, bool isHighContrast) {
    final chipToken = CarbonTheme.of(context).componentsTokens(context).chip;
    final highContrastColor = CarbonTheme.of(context)
        .colorScheme(context)
        .contentDefault;

    switch (state) {
      case CarbonChipControlState.enabled:
        // In order to reach the a11y AAA level, the tick icon chip is black
        return isHighContrast
            ? highContrastColor
            : chipToken.colorContentSelectedTickEnabled;
      case CarbonChipControlState.disabled:
        return chipToken.colorContentSelectedDisabled;
      case CarbonChipControlState.hovered:
        return chipToken.colorContentSelectedHover;
      case CarbonChipControlState.pressed:
        return chipToken.colorContentSelectedPressed;
      case CarbonChipControlState.focused:
        return chipToken.colorContentSelectedFocus;
    }
  }
}
