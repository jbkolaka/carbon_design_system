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

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:carbon_core/components/tag/carbon_tag.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

/// Enum representing the state of the tag control.
enum CarbonTagDimensions { width, height }

class CarbonTagSizeModifier {
  final BuildContext context;

  CarbonTagSizeModifier(this.context);

  /// Retrieves the min width and min height (double) for the tag based on the provided size enum.
  Map<String, double?> getMinWidthAndHeight(CarbonTagSize? size) {
    final theme = CarbonTheme.of(context).componentsTokens(context).tag;

    if (size == CarbonTagSize.small) {
      return {
        CarbonTagDimensions.width.name: theme.sizeMinWidthSmall,
        CarbonTagDimensions.height.name: theme.sizeMinHeightSmall,
      };
    } else {
      return {
        CarbonTagDimensions.width.name: theme.sizeMinWidthDefault,
        CarbonTagDimensions.height.name: theme.sizeMinHeightDefault,
      };
    }
  }

  /// Retrieves the width and height of icon (double) for the tag based on the provided size enum.
  Map<String, double?> getAssetsSize(CarbonTagSize? size) {
    final theme = CarbonTheme.of(context).componentsTokens(context).tag;

    if (size == CarbonTagSize.small) {
      return {
        CarbonTagDimensions.width.name: theme.sizeAssetSmall,
        CarbonTagDimensions.height.name: theme.sizeAssetSmall,
      };
    } else {
      return {
        CarbonTagDimensions.width.name: theme.sizeAssetDefault,
        CarbonTagDimensions.height.name: theme.sizeAssetDefault,
      };
    }
  }

  /// Retrieves the padding (EdgeInsetsDirectional) for the tag based on the provided size enum.
  EdgeInsetsDirectional getPadding(CarbonTagSize? size, bool isIcon) {
    final theme = CarbonTheme.of(context).componentsTokens(context).tag;

    if (!isIcon) {
      if (size == CarbonTagSize.small) {
        return EdgeInsetsDirectional.symmetric(
          vertical: theme.spacePaddingBlockSmall,
          horizontal: theme.spacePaddingInlineSmall,
        );
      } else {
        return EdgeInsetsDirectional.symmetric(
          vertical: theme.spacePaddingBlockDefault,
          horizontal: theme.spacePaddingInlineDefault,
        );
      }
    } else {
      if (size == CarbonTagSize.small) {
        return EdgeInsetsDirectional.only(
          top: theme.spacePaddingBlockSmall,
          start: theme.spacePaddingInlineAssetSmall,
          bottom: theme.spacePaddingBlockSmall,
          end: theme.spacePaddingInlineSmall,
        );
      } else {
        return EdgeInsetsDirectional.only(
          top: theme.spacePaddingBlockDefault,
          start: theme.spacePaddingInlineAssetDefault,
          bottom: theme.spacePaddingBlockDefault,
          end: theme.spacePaddingInlineDefault,
        );
      }
    }
  }

  /// Retrieves the spaceColumnGap (double) for the tag based on the provided size enum.
  double? getSizeColumnGap(CarbonTagSize? size) {
    final tagToken = CarbonTheme.of(context).componentsTokens(context).tag;

    return size == CarbonTagSize.small
        ? tagToken.spaceColumnGapSmall
        : tagToken.spaceColumnGapDefault;
  }

  /// Retrieves the padding (EdgeInsetsGeometry) for the loading assets state based on the provided size enum.
  EdgeInsetsGeometry getLoadingAssetsPadding(CarbonTagSize? size) {
    final tagToken = CarbonTheme.of(context).componentsTokens(context).tag;
    return EdgeInsetsGeometry.all(
      size != null && size == CarbonTagSize.small
          ? tagToken.spaceInsetProgressIndicatorSmall
          : tagToken.spaceInsetProgressIndicatorDefault,
    );
  }

  /// Retrieves the padding (EdgeInsetsGeometry) for the assets based on the provided size enum.
  EdgeInsetsGeometry getAssetsPadding(
    CarbonTagSize? size,
    CarbonTagLayout layout,
  ) {
    final tagToken = CarbonTheme.of(context).componentsTokens(context).tag;

    switch (layout) {
      case CarbonTagLayout.textAndIcon:
        return EdgeInsetsGeometry.all(
          size != null && size == CarbonTagSize.small
              ? tagToken.spaceInsetIconSmall
              : tagToken.spaceInsetIconDefault,
        );
      case CarbonTagLayout.textAndBullet:
        return EdgeInsetsGeometry.all(
          size != null && size == CarbonTagSize.small
              ? tagToken.spaceInsetBulletSmall
              : tagToken.spaceInsetBulletDefault,
        );
      case CarbonTagLayout.textOnly:
        return EdgeInsetsGeometry.all(
          CarbonTheme.of(context).borderTokens.radiusNone,
        );
    }
  }
}
