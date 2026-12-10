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
import 'package:carbon_core/components/tag/carbon_tag.dart';
import 'package:carbon_flutter_demo/ui/components/tag/tag_customization.dart';
import 'package:carbon_flutter_demo/ui/components/tag/tag_customization_utils.dart';
import 'package:carbon_flutter_demo/ui/components/tag/tag_enum.dart';
import 'package:carbon_flutter_demo/ui/utilities/component/status_enum.dart';

///
/// The TagCodeGenerator class is responsible for dynamically generating Flutter
/// code for the customization of a tag component. It leverages the tag's
/// customization state (such as label text, and layout) and
/// generates the corresponding code in string format, which can be used for
/// rendering or previewing the tag with the selected properties.
///
class TagCodeGenerator {
  // Static method to generate the code based on tag customization state
  static String updateCode(BuildContext context) {
    // Fetch the current tag customization state from context
    final TagCustomizationState? customizationState = TagCustomization.of(
      context,
    );

    // Get the text value for the tag from customization state
    String label = customizationState?.labelText ?? "Label";

    // Get the tag's layout from customization state
    CarbonTagLayout layout = TagCustomizationUtils.getLayout(
      customizationState?.selectedLayout as Object,
    );
    CarbonTagAppearance appearance = TagCustomizationUtils.getAppearance(
      customizationState!.selectedAppearance,
    );
    CarbonTagSize size = TagCustomizationUtils.getSize(
      customizationState.selectedSize as Object,
    );

    String? appearanceCode = appearance == CarbonTagAppearance.muted
        ? "CarbonTagAppearance.muted"
        : "CarbonTagAppearance.emphasized";
    String? sizeCode = size == CarbonTagSize.small
        ? "CarbonTagSize.small"
        : "CarbonTagSize.defaultSize";
    String? statusCode = _getStatusCode(customizationState);
    String? skeletonCode = customizationState.hasSkeleton
        ? ' skeleton: true'
        : null;

    List<String> params = [
      ' label: "$label",',
      ' appearance: $appearanceCode,',
      ' enabled: ${customizationState.hasEnabled},',
      ' size: $sizeCode,',
      ' status: $statusCode,',
      ' loading: ${customizationState.hasLoader},',
      ' roundedCorners: ${customizationState.hasRoundedCorner},',
    ];

    if (skeletonCode != null) {
      params.add(skeletonCode);
    }

    switch (layout) {
      case CarbonTagLayout.textOnly:
        return """CarbonTag.text(\n${params.join('\n  ')}\n);""";
      case CarbonTagLayout.textAndIcon:
        return """CarbonTag.icon(\n${params.join('\n  ')}\n);""";
      case CarbonTagLayout.textAndBullet:
        return """CarbonTag.bullet(\n${params.join('\n  ')}\n);""";
    }
  }

  static String _getStatusCode(TagCustomizationState customizationState) {
    final withIcon =
        customizationState.selectedLayout == TagEnumLayout.iconAndText;
    switch (customizationState.selectedStatus) {
      case StatusEnum.neutral:
        return """Neutral(${withIcon
            ? customizationState.isTinted
                  ? "icon: 'AppAssets.icons.assistanceTipsAndTricks'"
                  : "icon: 'AppAssets.icons.icUntintedSquare',"
            : ""}${withIcon ? "\ntinted: ${customizationState.isTinted}" : ""})""";
      case StatusEnum.accent:
        return """Accent(${withIcon
            ? customizationState.isTinted
                  ? "icon: 'AppAssets.icons.assistanceTipsAndTricks'"
                  : "icon: 'AppAssets.icons.icUntintedSquare',"
            : ""}${withIcon ? "\ntinted: ${customizationState.isTinted}" : ""})""";
      case StatusEnum.positive:
        return """Positive()""";
      case StatusEnum.info:
        return """Info()""";
      case StatusEnum.warning:
        return """Warning()""";
      default:
        return """Negative()""";
    }
  }
}
