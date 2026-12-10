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
import 'package:carbon_core/components/common/carbon_icon_status.dart';
import 'package:carbon_core/components/utilities/app_assets.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

/// Modifier class to handle color logic based on badge status.
class CarbonBadgeStatusModifier {
  final BuildContext context;

  CarbonBadgeStatusModifier(this.context);

  /// Returns the background color based on the badge status.
  Color? getStatusColor(
    CarbonIconStatus? status,
    bool isEnabled,
    bool iconType,
  ) {
    final colorTheme = CarbonTheme.of(context).colorScheme(context);

    if (!isEnabled) {
      return (iconType &&
              status is! Warning &&
              status is! Accent &&
              status is! Neutral)
          ? colorTheme.opacityTransparent
          : colorTheme.actionDisabled;
    }

    if (iconType &&
        (status != null &&
            (CarbonIconStatus.functionalStatuses.contains(
              status.runtimeType,
            )))) {
      return colorTheme.opacityTransparent;
    }

    if (status != null) {
      final iconTokens = CarbonTheme.of(context).componentsTokens(context).icon;

      return switch (status) {
        Neutral() => colorTheme.surfaceInverseHigh,
        Accent() => colorTheme.surfaceStatusAccentEmphasized,
        Positive() => colorTheme.surfaceStatusPositiveEmphasized,
        Info() => colorTheme.surfaceStatusInfoEmphasized,
        Warning() => iconTokens.colorContentStatusWarningExternalShape,
        Negative() => colorTheme.surfaceStatusNegativeEmphasized,
      };
    }
    return null;
  }

  /// Returns the background color based on the badge status.
  Color? getTextColor(CarbonIconStatus? status, bool isEnabled) {
    final colorTheme = CarbonTheme.of(context).colorScheme(context);

    if (!isEnabled) {
      return colorTheme.contentOnActionDisabled;
    }
    if (status != null) {
      return switch (status) {
        Neutral() => colorTheme.contentInverse,
        Accent() => colorTheme.contentOnStatusAccentEmphasized,
        Positive() => colorTheme.contentOnStatusPositiveEmphasized,
        Info() => colorTheme.contentOnStatusInfoEmphasized,
        Warning() => colorTheme.contentOnStatusWarningEmphasized,
        Negative() => colorTheme.contentOnStatusNegativeEmphasized,
      };
    }
    return null;
  }

  /// Returns the icon color based on the badge status.
  Color getIconColor(CarbonIconStatus? status, bool isEnabled) {
    final colorTheme = CarbonTheme.of(context).colorScheme(context);

    if (!isEnabled) {
      if (!CarbonIconStatus.functionalStatuses.contains(status.runtimeType)) {
        return colorTheme.contentOnActionDisabled;
      } else {
        return colorTheme.actionDisabled;
      }
    }
    if (status != null) {
      final iconTokens = CarbonTheme.of(context).componentsTokens(context).icon;

      return switch (status) {
        Neutral() => colorTheme.contentInverse,
        Accent() => colorTheme.contentOnStatusAccentEmphasized,
        Positive() => colorTheme.contentStatusPositive,
        Info() => colorTheme.contentStatusInfo,
        Warning() => iconTokens.colorContentStatusWarningInternalShape,
        Negative() => colorTheme.contentStatusNegative,
      };
    }
    return colorTheme.contentDefault;
  }

  /// Return the icon based on badge status
  String? getIcon(CarbonIconStatus? status) {
    if (status != null) {
      return switch (status) {
        // For those statuses, the icon is fixed and defined here.
        Positive() => AppAssets.icons.badgeIconTickConfirmationFill,
        Info() => AppAssets.icons.badgeIconInfoFill,
        Warning() => null,
        Negative() => AppAssets.icons.badgeIconErrorFill,

        // For the other Accent and Neutral the icon should be defined by user
        _ => null,
      };
    }
    return null;
  }
}
