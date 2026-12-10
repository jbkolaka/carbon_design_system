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
import 'package:carbon_core/components/common/carbon_icon.dart';
import 'package:carbon_core/components/link/carbon_link.dart';
import 'package:carbon_flutter_demo/ui/components/link/link_customization.dart';
import 'package:carbon_flutter_demo/ui/components/link/link_enum.dart';
import 'package:carbon_flutter_demo/ui/theme/theme_controller.dart';
import 'package:carbon_flutter_demo/ui/utilities/app_assets.dart';

/// Utility class to map tag customization options to corresponding CarbonLink attributes.
///
/// This class provides static methods to convert customization enums into the appropriate
/// [CarbonLink] properties. It includes methods for building the dedicated [CarbonLink]
/// constructor matching the selected layout. These methods help in translating
/// user-selected options into code that is used for link customization and rendering.

class LinkCustomizationUtils {
  /// Builds the [CarbonLink] widget matching the selected layout, using the
  /// dedicated constructor for each variant (icon, previous, next, external).
  static CarbonLink buildLink({
    required Color backgroundColor,
    required LinkCustomizationState customizationState,
    required ThemeController themeController,
    required VoidCallback? onPressed,
  }) {
    final label = getText(customizationState);
    final size = getSize(customizationState.selectedSize);
    final density = getDensity(customizationState.selectedDensity);
    final isTinted = customizationState.isTinted;
    final skeleton = customizationState.hasSkeleton;

    switch (customizationState.selectedLayout) {
      case LinkEnumLayout.textAndIcon:
        return CarbonLink.icon(
          label: label,
          icon: CarbonIcon(
            isTinted
                ? AppAssets.icons.assistanceTipsAndTricks(themeController)
                : AppAssets.icons.icUntintedSquare,
            tinted: isTinted,
            backgroundColor: backgroundColor,
          ),
          size: size,
          density: density,
          onPressed: onPressed,
          skeleton: skeleton,
        );
      case LinkEnumLayout.next:
        return CarbonLink.next(
          label: label,
          size: size,
          density: density,
          onPressed: onPressed,
          skeleton: skeleton,
        );
      case LinkEnumLayout.previous:
        return CarbonLink.previous(
          label: label,
          size: size,
          density: density,
          onPressed: onPressed,
          skeleton: skeleton,
        );
      case LinkEnumLayout.external:
        return CarbonLink.external(
          label: label,
          size: size,
          density: density,
          onPressed: onPressed,
          skeleton: skeleton,
        );
      case LinkEnumLayout.textOnly:
        return CarbonLink(
          label: label,
          size: size,
          density: density,
          onPressed: onPressed,
          skeleton: skeleton,
        );
    }
  }

  /// Determines the text to display.
  static String getText(LinkCustomizationState customizationState) {
    return customizationState.labelText;
  }

  /// Maps the enum to `CarbonLinkSize`.
  static CarbonLinkSize getSize(Object size) {
    switch (size) {
      case LinkEnumSize.small:
        return CarbonLinkSize.small;
      default:
        return CarbonLinkSize.defaultSize;
    }
  }

  /// Maps the enum to `CarbonLinkDensity`.
  static CarbonLinkDensity getDensity(Object density) {
    switch (density) {
      case LinkEnumDensity.compact:
        return CarbonLinkDensity.compact;
      default:
        return CarbonLinkDensity.defaultDensity;
    }
  }
}
