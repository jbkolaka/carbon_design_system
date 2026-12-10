//
// Software Name: OUDS Flutter
// SPDX-FileCopyrightText: Copyright (c) Orange SA
// SPDX-License-Identifier: MIT
//
// This software is distributed under the MIT license,
// the text of which is available at https://opensource.org/license/MIT/
// or see the "LICENSE" file for more details.
//
// Software description: Flutter library of reusable graphical components
//

import 'package:carbon_core/components/divider/carbon_divider.dart';
import 'package:carbon_flutter_demo/ui/components/divider/divider_enum.dart';

/// Utility class to map divider customization options to corresponding CarbonDivider attributes.
///
/// This class provides static methods to convert customization enums into the appropriate
/// [CarbonDivider] properties. It includes methods for determining the divider color,
/// based on the input enum values. These methods help in translating
/// user-selected options into code that is used for button customization and rendering.

class DividerCustomizationUtils {
  /// Maps the color enum to `CarbonDividerColor`.
  static CarbonDividerColor getCarbonDividerColor(DividerEnumColor? color) {
    switch (color) {
      case DividerEnumColor.onBrandPrimary:
        return CarbonDividerColor.onBrandPrimary;
      case DividerEnumColor.muted:
        return CarbonDividerColor.muted;
      case DividerEnumColor.emphasized:
        return CarbonDividerColor.emphasized;
      case DividerEnumColor.brandPrimary:
        return CarbonDividerColor.brandPrimary;
      case DividerEnumColor.alwaysBlack:
        return CarbonDividerColor.alwaysBlack;
      case DividerEnumColor.alwaysOnBlack:
        return CarbonDividerColor.alwaysOnBlack;
      case DividerEnumColor.alwaysWhite:
        return CarbonDividerColor.alwaysWhite;
      case DividerEnumColor.alwaysOnWhite:
        return CarbonDividerColor.alwaysOnWhite;
      default:
        return CarbonDividerColor.defaultColor;
    }
  }
}
