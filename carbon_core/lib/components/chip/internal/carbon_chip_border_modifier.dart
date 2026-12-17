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

/// @nodoc
library;

import 'package:material_ui/material_ui.dart';
import 'package:carbon_core/components/chip/internal/carbon_chip_control_state.dart';
import 'package:carbon_core/components/common/CarbonBorder.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

/// A class that provides the border color for the CarbonChip based on its state and selection
class CarbonChipControlBorderModifier {
  final BuildContext context;

  CarbonChipControlBorderModifier(this.context);

  /// Gets the borderSide based on the chip state and whether it is selected
  Border? getBorder(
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
          // In order to reach the a11y AAA level, the selected chip is black
          return CarbonBorder().borderAll(
            color: isHighContrast
                ? highContrastColor
                : chipToken.colorBorderSelectedEnabled,
            width: chipToken.borderWidthSelected,
          );
        case CarbonChipControlState.disabled:
          return CarbonBorder().borderAll(
            color: chipToken.colorBorderSelectedDisabled,
            width: chipToken.borderWidthSelected,
          );
        case CarbonChipControlState.hovered:
          return CarbonBorder().borderAll(
            color: chipToken.colorBorderSelectedHover,
            width: chipToken.borderWidthSelected,
          );
        case CarbonChipControlState.pressed:
          return CarbonBorder().borderAll(
            color: chipToken.colorBorderSelectedPressed,
            width: chipToken.borderWidthSelected,
          );
        case CarbonChipControlState.focused:
          return CarbonBorder().borderAll(
            color: chipToken.colorBorderSelectedFocus,
            width: chipToken.borderWidthSelected,
          );
      }
    } else {
      switch (state) {
        case CarbonChipControlState.enabled:
          return CarbonBorder().borderAll(
            color: chipToken.colorBorderUnselectedEnabled,
            width: chipToken.borderWidthUnselected,
          );
        case CarbonChipControlState.disabled:
          return CarbonBorder().borderAll(
            color: chipToken.colorBorderUnselectedDisabled,
            width: chipToken.borderWidthUnselected,
          );
        case CarbonChipControlState.hovered:
          return CarbonBorder().borderAll(
            color: chipToken.colorBorderUnselectedHover,
            width: chipToken.borderWidthUnselectedInteraction,
          );
        case CarbonChipControlState.pressed:
          return CarbonBorder().borderAll(
            color: chipToken.colorBorderUnselectedPressed,
            width: chipToken.borderWidthUnselectedInteraction,
          );
        case CarbonChipControlState.focused:
          return CarbonBorder().borderAll(
            color: chipToken.colorBorderUnselectedFocus,
            width: chipToken.borderWidthUnselectedInteraction,
          );
      }
    }
  }
}
