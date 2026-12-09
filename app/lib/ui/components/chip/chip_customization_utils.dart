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

import 'package:material_ui/material_ui.dart';
import 'package:carbon_core/components/chip/carbon_suggestion_chip.dart';
import 'package:carbon_core/components/common/carbon_icon.dart';
import 'package:carbon_flutter_demo/ui/components/chip/chip_customization.dart';
import 'package:carbon_flutter_demo/ui/components/chip/chip_enum.dart';
import 'package:carbon_flutter_demo/ui/theme/theme_controller.dart';
import 'package:carbon_flutter_demo/ui/utilities/app_assets.dart';

/// Utility class to map chip customization options to corresponding CarbonChip attributes.
///
/// This class provides static methods to convert customization enums into the appropriate
/// [CarbonSuggestionChip] properties. It includes methods for determining the chip layout based on the input enum values.
/// These methods help in translating
/// user-selected options into code that is used for chip customization and rendering.

class ChipCustomizationUtils {
  /// Maps the layout enum to `CarbonChipLayout`.
  static CarbonChipLayout getLayout(Object layout) {
    switch (layout) {
      case ChipEnumLayout.iconOnly:
        return CarbonChipLayout.iconOnly;
      case ChipEnumLayout.textOnly:
        return CarbonChipLayout.textOnly;
      case ChipEnumLayout.iconAndText:
        return CarbonChipLayout.iconAndText;
      default:
        return CarbonChipLayout.textOnly;
    }
  }

  /// Determines the icon to display based on the selected layout.
  static CarbonIcon? getIcon(
    ChipCustomizationState? customizationState,
    ThemeController themeController,
    Color backgroundColor,
    String? semanticsLabel,
  ) {
    if (customizationState?.selectedLayout == ChipEnumLayout.iconOnly ||
        customizationState?.selectedLayout == ChipEnumLayout.iconAndText) {
      return CarbonIcon(
        customizationState?.tintedIcon == true
            ? AppAssets.icons.assistanceTipsAndTricks(themeController)
            : AppAssets.icons.icUntintedSquare,
        tinted: customizationState?.tintedIcon == true,
        backgroundColor: customizationState?.tintedIcon == true
            ? null
            : backgroundColor,
        semanticsLabel: semanticsLabel,
      );
    }
    return null;
  }

  /// Determines the text to display based on the selected layout.
  static String? getText(ChipCustomizationState? customizationState) {
    if (customizationState?.selectedLayout == ChipEnumLayout.textOnly ||
        customizationState?.selectedLayout == ChipEnumLayout.iconAndText) {
      return customizationState?.labelText;
    }
    return null;
  }
}
