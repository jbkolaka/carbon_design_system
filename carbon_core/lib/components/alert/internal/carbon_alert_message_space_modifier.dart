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
import 'package:carbon_core/components/alert/carbon_alert_message.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

/// A utility class to calculate spacing within an [CarbonAlertMessage].
///
/// This is an internal helper and is not intended for public use.
class CarbonAlertMessageSpaceModifier {
  /// Calculates the vertical space gap for the main content row of an alert.
  ///
  /// Returns the `spaceRowGap` from the theme's alert tokens if the [actionLink]
  /// is non-null, has text, and is positioned at the bottom. Otherwise, returns `null`.
  static double? getRowSpaceGarp(
    BuildContext context,
    CarbonAlertMessageActionLayout? actionLink,
  ) {
    final alertTokens = CarbonTheme.of(context).componentsTokens(context).alert;

    if (actionLink != null &&
        actionLink.text.isNotEmpty &&
        actionLink.layout == CarbonAlertMessageActionLayoutEnum.bottom) {
      return alertTokens.spaceRowGap;
    }
    return null;
  }
}
