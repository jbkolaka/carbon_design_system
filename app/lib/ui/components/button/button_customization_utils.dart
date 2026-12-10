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
import 'package:carbon_core/components/button/carbon_button.dart';
import 'package:carbon_core/components/common/carbon_icon.dart';
import 'package:carbon_flutter_demo/l10n/app_localizations.dart';
import 'package:carbon_flutter_demo/ui/components/button/button_customization.dart';
import 'package:carbon_flutter_demo/ui/components/button/button_enum.dart';
import 'package:carbon_flutter_demo/ui/theme/theme_controller.dart';
import 'package:carbon_flutter_demo/ui/utilities/app_assets.dart';

/// Utility class to map button customization options to corresponding CarbonButton attributes.
///
/// This class provides static methods to convert customization enums into the appropriate
/// [CarbonButton] properties. It includes methods for determining the button appearance,
/// style, and layout based on the input enum values. These methods help in translating
/// user-selected options into code that is used for button customization and rendering.

class ButtonCustomizationUtils {
  /// Maps the appearance enum to `CarbonButtonAppearance`.
  static CarbonButtonAppearance getAppearance(Object appearance) {
    switch (appearance) {
      case ButtonEnumAppearance.minimal:
        return CarbonButtonAppearance.minimal;
      case ButtonEnumAppearance.negative:
        return CarbonButtonAppearance.negative;
      case ButtonEnumAppearance.strong:
        return CarbonButtonAppearance.strong;
      case ButtonEnumAppearance.brand:
        return CarbonButtonAppearance.brand;
      default:
        return CarbonButtonAppearance.defaultAppearance;
    }
  }

  /// Displays the loader if it is selected .
  static bool? getLoader(ButtonCustomizationState? customizationState) {
    if (customizationState?.hasLoader == true) {
      return true;
    }
    return null;
  }

  /// Maps the size enum to `CarbonButtonSize`.
  static CarbonButtonSize getSize(Object size) {
    switch (size) {
      case ButtonEnumSize.small:
        return CarbonButtonSize.small;
      default:
        return CarbonButtonSize.defaultSize;
    }
  }

  /// Maps the layout enum to `CarbonButtonLayout`.
  static CarbonButtonLayout getLayout(Object layout) {
    switch (layout) {
      case ButtonEnumLayout.iconOnly:
        return CarbonButtonLayout.iconOnly;
      case ButtonEnumLayout.textOnly:
        return CarbonButtonLayout.textOnly;
      case ButtonEnumLayout.iconAndText:
        return CarbonButtonLayout.iconAndText;
      default:
        return CarbonButtonLayout.textOnly;
    }
  }

  /// Determines the icon to display based on the selected layout.
  ///
  /// Uses a single-color, theme-tintable asset when [ButtonCustomizationState.isTinted]
  /// is true, or a multi-color asset kept as-is (untinted) otherwise. This mirrors
  /// the behavior used in the Link component demo.
  static CarbonIcon? getIcon(
    ButtonCustomizationState? customizationState,
    ThemeController themeController,
    Color backgroundColor,
    String semanticsLabel,
  ) {
    final iconOnly =
        customizationState?.selectedLayout == ButtonEnumLayout.iconOnly;
    final iconAndText =
        customizationState?.selectedLayout == ButtonEnumLayout.iconAndText;

    if (iconOnly || iconAndText) {
      return customizationState?.isTinted == true
          ? CarbonIcon(
              AppAssets.icons.assistanceTipsAndTricks(themeController),
              semanticsLabel: iconOnly ? semanticsLabel : null,
            )
          : CarbonIcon(
              AppAssets.icons.icUntintedSquare,
              tinted: false,
              backgroundColor: backgroundColor,
              semanticsLabel: iconOnly ? semanticsLabel : null,
            );
    }
    return null;
  }

  /// Determines the text to display based on the selected layout.
  static String? getText(ButtonCustomizationState? customizationState) {
    if (customizationState?.selectedLayout == ButtonEnumLayout.textOnly ||
        customizationState?.selectedLayout == ButtonEnumLayout.iconAndText) {
      return customizationState?.textValue;
    }
    return null;
  }

  /// Maps the layout enum to `CarbonNavigationButtonLayout`.
  static CarbonNavigationButtonLayout getNavigationLayout(
    NavigationButtonLayoutEnum layout,
  ) {
    switch (layout) {
      case NavigationButtonLayoutEnum.next:
        return CarbonNavigationButtonLayout.next;
      case NavigationButtonLayoutEnum.previous:
        return CarbonNavigationButtonLayout.previous;
    }
  }

  /// Maps the appearance enum to `CarbonNavigationButtonAppearance`.
  static CarbonNavigationButtonAppearance getNavigationAppearance(
    Object appearance,
  ) {
    switch (appearance) {
      case NavigationButtonEnumAppearance.minimal:
        return CarbonNavigationButtonAppearance.minimal;
      case NavigationButtonEnumAppearance.strong:
        return CarbonNavigationButtonAppearance.strong;
      case NavigationButtonEnumAppearance.brand:
        return CarbonNavigationButtonAppearance.brand;
      default:
        return CarbonNavigationButtonAppearance.defaultAppearance;
    }
  }

  /// Determines the text to display based on the selected layout.
  static String? getSemanticsLabel(
    BuildContext context,
    ButtonCustomizationState? customizationState,
  ) {
    if (customizationState!.textValue.isEmpty) {
      if (customizationState.selectedChevron ==
          NavigationButtonLayoutEnum.next) {
        return context
            .l10n
            .app_components_button_navigationButton_chevron_next_a11y;
      } else {
        return context
            .l10n
            .app_components_button_navigationButton_chevron_previous_a11y;
      }
    }
    return null;
  }
}
