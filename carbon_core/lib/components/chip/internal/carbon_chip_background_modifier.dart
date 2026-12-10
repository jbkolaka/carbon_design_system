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
import 'package:carbon_theme_contract/carbon_theme.dart';

/// Used to apply the right background color associated to the state
class CarbonChipControlBackgroundColorModifier {
  final BuildContext context;

  CarbonChipControlBackgroundColorModifier(this.context);

  Color? getBackgroundColor(
    CarbonChipControlState state, [
    bool isSelected = false,
  ]) {
    final chipToken = CarbonTheme.of(context).componentsTokens(context).chip;
    final selected = isSelected == true;

    switch (state) {
      case CarbonChipControlState.enabled:
        return selected
            ? chipToken.colorBgSelectedEnabled
            : chipToken.colorBgUnselectedEnabled;
      case CarbonChipControlState.disabled:
        return selected
            ? chipToken.colorBgSelectedDisabled
            : chipToken.colorBgUnselectedDisabled;
      case CarbonChipControlState.hovered:
        return selected
            ? chipToken.colorBgSelectedHover
            : chipToken.colorBgUnselectedHover;
      case CarbonChipControlState.pressed:
        return selected
            ? chipToken.colorBgSelectedPressed
            : chipToken.colorBgUnselectedPressed;
      case CarbonChipControlState.focused:
        return selected
            ? chipToken.colorBgSelectedFocus
            : chipToken.colorBgUnselectedFocus;
    }
  }
}
