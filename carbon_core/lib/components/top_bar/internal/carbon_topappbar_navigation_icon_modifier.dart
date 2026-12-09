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
import 'package:carbon_core/components/common/carbon_icon.dart';
import 'package:carbon_core/components/top_bar/carbon_top_bar.dart';
import 'package:carbon_core/components/utilities/app_assets.dart';
import 'package:carbon_core/l10n/gen/carbon_localizations.dart';

class CarbonTopAppBarNavigationIconModifier {
  CarbonTopAppBarNavigationIconModifier();

  /// Retrieves the navigation icon for the top app bar based on the provided [CarbonTopBarActionType] enum.
  CarbonIcon? getNavigationIcon(
    CarbonTopBarActionType? type,
    String? customLeadingIcon,
  ) {
    switch (type) {
      case CarbonTopBarActionType.back:
        return CarbonIcon(AppAssets.icons.componentButtonPrevious);
      case CarbonTopBarActionType.close:
        return CarbonIcon(AppAssets.icons.componentButtonExpurge);
      case CarbonTopBarActionType.menu:
        return CarbonIcon(AppAssets.icons.functionalNavigationMenuBar);
      case CarbonTopBarActionType.custom:
        return CarbonIcon(customLeadingIcon ?? "");
      default:
        return null;
    }
  }

  /// Retrieves the semantic label for the top app bar based on the provided [CarbonTopBarActionType] enum.
  String? getNavigationIconLabel(
    BuildContext context,
    CarbonTopBarActionType? type,
    String? semanticLabel,
  ) {
    switch (type) {
      case CarbonTopBarActionType.back:
        return CarbonLocalizations.of(
          context,
        )?.core_topAppBar_backNavigationIcon_a11y;
      case CarbonTopBarActionType.close:
        return CarbonLocalizations.of(
          context,
        )?.core_topAppBar_closeNavigationIcon_a11y;
      case CarbonTopBarActionType.menu:
        return CarbonLocalizations.of(
          context,
        )?.core_topAppBar_menuNavigationIcon_a11y;
      case CarbonTopBarActionType.custom:
        return semanticLabel;
      default:
        return null;
    }
  }
}
