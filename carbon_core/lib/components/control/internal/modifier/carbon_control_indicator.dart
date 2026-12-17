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
import 'package:carbon_core/components/control/carbon_control_item.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

/// A class that provides the tick color for the CarbonCheckbox/CarbonRadioButton/CarbonSwitch based on its state and error status.
class CarbonControlIndicatorModifier {
  final BuildContext context;

  CarbonControlIndicatorModifier(this.context);

  /// Returns the size of the indicator based on the control type.
  ///
  /// If the type is not `switchButton` and is `radio`, this function returns
  /// the size of the radio button indicator.
  /// Otherwise, it returns the size of the checkbox indicator.
  ///
  /// [type] : The control type, of type `CarbonControlItemType`.
  /// [context] : The Flutter build context needed to access themes.
  ///
  /// Returns: The size of the indicator as a `double`.
  double getSizeIndicator(CarbonControlItemType type, BuildContext context) {
    // Check if the type is not switchButton and is radio
    if (type != CarbonControlItemType.switchButton &&
        type == CarbonControlItemType.radio) {
      // Return the size of the radio button indicator
      return CarbonTheme.of(context)
          .componentsTokens(context)
          .controlListItem
          .sizeControlIndicator;
    } else {
      // Return the size of the checkbox indicator
      return CarbonTheme.of(context)
          .componentsTokens(context)
          .controlListItem
          .sizeControlIndicator;
    }
  }
}
