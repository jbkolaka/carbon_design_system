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
import 'package:carbon_theme_contract/config/carbon_theme_config_model.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

/// Used to apply a border with color, radius
class CarbonAlertMessageBorderModifier {
  /// Static method to get the border radius for an alert message based on the border parameter.
  /// Returns a [BorderRadius] object with the appropriate radius value.
  static BorderRadius getBorderRadius(BuildContext context) {
    final alertTokens = CarbonTheme.of(context).componentsTokens(context).alert;
    final alertMessageRounded =
        CarbonThemeConfigModel.of(context)?.alertMessage?.rounded ?? false;
    switch (alertMessageRounded) {
      case true:
        return BorderRadius.circular(alertTokens.borderRadiusRounded);
      case false:
        return BorderRadius.circular(alertTokens.borderRadiusDefault);
    }
  }
}
