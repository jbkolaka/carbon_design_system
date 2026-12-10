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
import 'package:carbon_core/components/link/carbon_link.dart';
import 'package:carbon_flutter_demo/ui/components/link/link_customization.dart';
import 'package:carbon_flutter_demo/ui/components/link/link_customization_utils.dart';
import 'package:carbon_flutter_demo/ui/components/link/link_enum.dart';

///
/// The TagCodeGenerator class is responsible for dynamically generating Flutter
/// code for the customization of a link component. It leverages the link's
/// customization state (such as label text, and layout) and
/// generates the corresponding code in string format, which can be used for
/// rendering or previewing the link with the selected properties.
///
class LinkCodeGenerator {
  // Static method to generate the code based on link customization state
  static String updateCode(BuildContext context) {
    // Fetch the current tag customization state from context
    final LinkCustomizationState? customizationState = LinkCustomization.of(
      context,
    );

    // Get the text value for the tag from customization state
    String label = customizationState?.labelText ?? "Label";

    // Get layout & size from customization state
    LinkEnumLayout layout =
        customizationState?.selectedLayout ?? LinkEnumLayout.textOnly;
    CarbonLinkSize size = LinkCustomizationUtils.getSize(
      customizationState?.selectedSize as Object,
    );
    CarbonLinkDensity density = LinkCustomizationUtils.getDensity(
      customizationState?.selectedDensity as Object,
    );

    String? sizeCode = size == CarbonLinkSize.small
        ? CarbonLinkSize.small.toString()
        : 'CarbonLinkSize.default';
    String? densityCode = density == CarbonLinkDensity.compact
        ? CarbonLinkDensity.compact.toString()
        : 'CarbonLinkDensity.default';
    String? pressedCode =
        " ${customizationState?.hasEnabled == true ? "() {}" : 'null'}";

    // Determines the dedicated CarbonLink constructor name matching the layout.
    String constructorName = switch (layout) {
      LinkEnumLayout.textAndIcon => "CarbonLink.icon",
      LinkEnumLayout.next => "CarbonLink.next",
      LinkEnumLayout.previous => "CarbonLink.previous",
      LinkEnumLayout.external => "CarbonLink.external",
      LinkEnumLayout.textOnly => "CarbonLink",
    };

    List<String> params = [
      '  label: "$label",',
      if (layout == LinkEnumLayout.textAndIcon) ...[
        '  icon: CarbonIcon(${customizationState?.isTinted == true ? 'AppAssets.icons.assistanceTipsAndTricks' : 'AppAssets.icons.icUntintedSquare'}, tinted: ${customizationState?.isTinted ?? true}),',
      ],
      '  size: $sizeCode,',
      '  density: $densityCode,',
      '  onPressed:$pressedCode',
      if (customizationState?.hasSkeleton == true) '  skeleton: true,',
    ];

    // Base widget
    String code = "$constructorName(\n${params.join('\n')}\n)";

    // Apply colored surface wrapper if needed
    code = coloredSurfaceCodeModifier(context, code);

    return "$code;";
  }

  // Method to wrap code with colored background or theme if needed
  static String coloredSurfaceCodeModifier(
    BuildContext context,
    String childCode,
  ) {
    final LinkCustomizationState? customizationState = LinkCustomization.of(
      context,
    );

    if (customizationState?.hasOnColoredBox == true) {
      return '''
CarbonTheme(
  themeContract: WhiteTheme(),
  themeMode: ThemeMode.light,
  onColoredSurface: true,
  child: Builder(
    builder: (context) {
      return CarbonColoredBox(
        color: CarbonColoredBoxColor.brandPrimary,
        child: $childCode,
      );
    },
  ),
)''';
    }

    return childCode;
  }
}
