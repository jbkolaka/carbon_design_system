/*
 * // Software Name: Carbon Design System Flutter
 * // SPDX-FileCopyrightText: Copyright (c) IBM Corp.
 * // SPDX-License-Identifier: Apache-2.0
 * //
 * // This software is distributed under the Apache-2.0 license,
 * // the text of which is available at https://www.apache.org/licenses/LICENSE-2.0
 * // or see the "LICENSE" file for more details.
 * //
 * // Software description: Flutter library of reusable graphical components
 * //
 */

/// @nodoc
library;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:carbon_core/components/link/carbon_link.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

/// Enum representing the state of the Link control.
enum CarbonLinkDimensions { width, height }

class CarbonLinkSizeModifier {
  final BuildContext context;

  CarbonLinkSizeModifier(this.context);

  /// Retrieves the min width and min height (double) for the Link based on the provided size and density.
  Map<String, double?> getMinWidthAndHeight(
    CarbonLinkSize size,
    CarbonLinkDensity density,
  ) {
    final theme = CarbonTheme.of(context).componentsTokens(context).link;

    if (density == CarbonLinkDensity.compact) {
      return {
        CarbonLinkDimensions.width.name: theme.sizeMinWidth,
        CarbonLinkDimensions.height.name: theme.sizeMinHeightCompactDensity,
      };
    }

    //default density
    if (size == CarbonLinkSize.small) {
      return {
        CarbonLinkDimensions.width.name: theme.sizeMinWidth,
        CarbonLinkDimensions.height.name: theme.sizeMinHeightSmall,
      };
    } else {
      return {
        CarbonLinkDimensions.width.name: theme.sizeMinWidth,
        CarbonLinkDimensions.height.name: theme.sizeMinHeightDefault,
      };
    }
  }

  /// Retrieves the width and height of icon/ chevron (double) for the Link based on the provided size enum.
  Map<String, double?> getIconSize(CarbonLinkSize size) {
    final theme = CarbonTheme.of(context).componentsTokens(context).link;

    if (size == CarbonLinkSize.small) {
      return {
        CarbonLinkDimensions.width.name: theme.sizeIconSmall,
        CarbonLinkDimensions.height.name: theme.sizeIconSmall,
      };
    } else {
      return {
        CarbonLinkDimensions.width.name: theme.sizeIconDefault,
        CarbonLinkDimensions.height.name: theme.sizeIconDefault,
      };
    }
  }

  /// Retrieves the spaceColumnGap (double) for the Link based on the provided size enum.
  // the param layout will be removed
  double? getSizeColumnGap(
    CarbonLinkSize size,
    CarbonLinkLayout layout,
    CarbonLinkIndicator? indicator,
    String? icon,
  ) {
    final linkToken = CarbonTheme.of(context).componentsTokens(context).link;

    if (indicator == null && icon != null) {
      //textAndIcon
      return size == CarbonLinkSize.small
          ? linkToken.spaceColumnGapIconSmall
          : linkToken.spaceColumnGapIconDefault;
    } else if (indicator != null) {
      return size == CarbonLinkSize.small
          ? linkToken.spaceColumnGapChevronSmall
          : linkToken.spaceColumnGapChevronDefault;
    }
    switch (layout) {
      case CarbonLinkLayout.textAndIcon:
        return size == CarbonLinkSize.small
            ? linkToken.spaceColumnGapIconSmall
            : linkToken.spaceColumnGapIconDefault;
      case CarbonLinkLayout.textOnly:
        throw UnimplementedError(
          "Error status for textOnly ColumnGap is not relevant",
        );
      case CarbonLinkLayout.back:
      case CarbonLinkLayout.next:
        return size == CarbonLinkSize.small
            ? linkToken.spaceColumnGapChevronSmall
            : linkToken.spaceColumnGapChevronDefault;
    }
  }

  /// Retrieves the block/inline padding ([EdgeInsetsDirectional]) for the Link based on the provided size and density.
  EdgeInsetsDirectional getPadding(
    CarbonLinkSize size,
    CarbonLinkDensity density,
  ) {
    final linkToken = CarbonTheme.of(context).componentsTokens(context).link;

    if (density == CarbonLinkDensity.compact) {
      return EdgeInsetsDirectional.symmetric(
        vertical: size == CarbonLinkSize.small
            ? linkToken.spacePaddingBlockCompactDensitySmall
            : linkToken.spacePaddingBlockCompactDensityDefault,
        horizontal: linkToken.spacePaddingInline,
      );
    }

    // density = Default
    if (size == CarbonLinkSize.small) {
      return EdgeInsetsDirectional.symmetric(
        vertical: linkToken.spacePaddingBlockSmall,
        horizontal: linkToken.spacePaddingInline,
      );
    } else {
      return EdgeInsetsDirectional.symmetric(
        vertical: linkToken.spacePaddingBlockDefault,
        horizontal: linkToken.spacePaddingInline,
      );
    }
  }
}
