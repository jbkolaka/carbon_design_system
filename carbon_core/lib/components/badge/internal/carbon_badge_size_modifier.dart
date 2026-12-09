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

import 'package:material_ui/material_ui.dart';
import 'package:carbon_core/components/badge/carbon_badge.dart';
import 'package:carbon_core/components/common/carbon_icon_status.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

class CarbonBadgeSizeModifier {
  final BuildContext context;

  CarbonBadgeSizeModifier(this.context);

  /// Retrieves the size (double) for the badge based on the provided size enum.
  double getSize(CarbonBadgeSize? state) {
    final theme = CarbonTheme.of(context).componentsTokens(context).badge;

    switch (state) {
      case CarbonBadgeSize.xsmall:
        return theme.sizeXsmall;
      case CarbonBadgeSize.small:
        return theme.sizeSmall;
      case CarbonBadgeSize.medium:
        return theme.sizeMedium;
      case CarbonBadgeSize.large:
        return theme.sizeLarge;
      case null:
        return theme.sizeMedium;
    }
  }

  double getBadgeIconOffsetsPadding(
    CarbonBadgeSize? size,
    CarbonIconStatus? status,
  ) {
    final badgeToken = CarbonTheme.of(context).componentsTokens(context).badge;
    if (!CarbonIconStatus.functionalStatuses.contains(status.runtimeType)) {
      switch (size) {
        case CarbonBadgeSize.xsmall:
          return badgeToken.spaceInsetXsmall;
        case CarbonBadgeSize.small:
          return badgeToken.spaceInsetSmall;
        case CarbonBadgeSize.medium:
        case CarbonBadgeSize.large:
          return badgeToken.spaceInsetMediumLarge;
        case null:
          return badgeToken.sizeMedium;
      }
    }
    return 0.0;
  }
}
