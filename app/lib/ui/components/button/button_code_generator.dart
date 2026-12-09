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
import 'package:carbon_flutter_demo/ui/components/button/button_customization.dart';
import 'package:carbon_flutter_demo/ui/components/button/button_customization_utils.dart';

///
/// The ButtonCodeGenerator class is responsible for dynamically generating Flutter
/// code for the customization of a button component. It leverages the button's
/// customization state (such as label text, appearance, style, and layout) and
/// generates the corresponding code in string format, which can be used for
/// rendering or previewing the button with the selected properties.
///
class ButtonCodeGenerator {
  // Static method to generate the code based on button customization state
  static String updateCode(BuildContext context) {
    // Fetch the current button customization state from context
    final ButtonCustomizationState? customizationState = ButtonCustomization.of(
      context,
    );

    // Get the text value for the button from customization state
    String label = customizationState?.textValue ?? "Button";

    // Get the button's appearance, style, and layout from customization state
    CarbonButtonAppearance appearance = ButtonCustomizationUtils.getAppearance(
      customizationState?.selectedAppearance as Object,
    );
    CarbonButtonLayout layout = ButtonCustomizationUtils.getLayout(
      customizationState?.selectedLayout as Object,
    );

    String code = '';

    // Use the CarbonButton.small constructor when the small size is selected, CarbonButton otherwise
    String buttonSizeConstructor = buttonVariant(context);

    // Switch on the layout type and generate the corresponding code
    switch (layout) {
      case CarbonButtonLayout.textOnly:
        code =
            """${coloredSurfaceCodeModifier(context)}$buttonSizeConstructor(\n label: "$label",\n appearance: ${appearance.toString()},${fullWidthCodeModifier(context)}${loaderCodeModifier(context)}\n${skeletonCode(context)}\n${disableCode(context)}""";
        break;

      case CarbonButtonLayout.iconOnly:
        code =
            """${coloredSurfaceCodeModifier(context)}$buttonSizeConstructor(\n icon: ${iconCode(context)},\n appearance: ${appearance.toString()},${fullWidthCodeModifier(context)}${loaderCodeModifier(context)}\n${skeletonCode(context)}\n${disableCode(context)}\n${skeletonCode(context)}""";
        break;

      case CarbonButtonLayout.iconAndText:
        code =
            """${coloredSurfaceCodeModifier(context)}$buttonSizeConstructor(\nicon: ${iconCode(context)},\n label: "$label",\n appearance: ${appearance.toString()},${fullWidthCodeModifier(context)}${loaderCodeModifier(context)}\n${skeletonCode(context)}\n${disableCode(context)}\n${skeletonCode(context)}""";
        break;
    }

    return code; // Return the generated code as a string
  }

  // Method to generate the disable code for the button's onPressed callback
  static String disableCode(BuildContext context) {
    final ButtonCustomizationState? customizationState = ButtonCustomization.of(
      context,
    );

    String end = customizationState?.hasOnColoredBox == true ? " ),\n);" : ");";

    // Return the onPressed callback code with its enabled or disabled state
    return " onPressed: ${customizationState?.hasEnabled == true ? "() {}" : 'null'},\n$end";
  }

  static String loaderCodeModifier(BuildContext context) {
    final ButtonCustomizationState? customizationState = ButtonCustomization.of(
      context,
    );
    if (customizationState?.hasLoader == true) {
      return "\n isLoading: true,";
    } else {
      return "";
    }
  }

  static String fullWidthCodeModifier(BuildContext context) {
    final ButtonCustomizationState? customizationState = ButtonCustomization.of(
      context,
    );
    if (customizationState?.hasFullWidth == true) {
      return "\n isFullWidth: ${customizationState?.hasFullWidth},";
    } else {
      return "";
    }
  }

  // Method to generate the CarbonIcon code for icon-bearing buttons, embedding
  // the tinted state and, when untinted, the brand-colored background.
  static String iconCode(BuildContext context) {
    final ButtonCustomizationState? customizationState = ButtonCustomization.of(
      context,
    );
    final bool isTinted = customizationState?.isTinted ?? true;
    return isTinted
        ? " CarbonIcon('AppAssets.icons.assistanceTipsAndTricks')"
        : " CarbonIcon('AppAssets.icons.icUntintedSquare', tinted: false)";
  }

  // Method to generate the constructor name based on the selected size:
  // `CarbonButton.small` when small size is selected, `CarbonButton` otherwise
  static String buttonVariant(BuildContext context) {
    final ButtonCustomizationState? customizationSizeState =
        ButtonCustomization.of(context);
    CarbonButtonSize size = ButtonCustomizationUtils.getSize(
      customizationSizeState?.selectedSize as Object,
    );
    return size == CarbonButtonSize.small
        ? "CarbonButton.small"
        : "CarbonButton";
  }

  // Method to generate code for a colored surface wrapper around the button, if needed
  static String coloredSurfaceCodeModifier(BuildContext context) {
    final ButtonCustomizationState? customizationState = ButtonCustomization.of(
      context,
    );

    String code = '';

    // If the button should have a colored surface, wrap the button in CarbonColoredBox
    if (customizationState?.hasOnColoredBox == true) {
      code = '''CarbonColoredBox(\n color: CarbonColoredBoxColor.brandPrimary,\n child: ''';
    }

    return code;
  }

  // Method to generate the skeleton code
  static String skeletonCode(BuildContext context) {
    final ButtonCustomizationState? customizationState = ButtonCustomization.of(
      context,
    );
    return customizationState?.hasSkeleton == true ? ' skeleton: true,' : '';
  }
}
