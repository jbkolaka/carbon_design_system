/*
 * // Software Name: OUDS Flutter
 * // SPDX-FileCopyrightText: Copyright (c) Orange SA
 * // SPDX-License-Identifier: MIT
 * //
 * // This software is distributed under the MIT license,
 * // the text of which is available at https://opensource.org/license/MIT/
 * // or see the "LICENSE" file for more details.
 * //
 * // Software description: Flutter library of reusable graphical components
 * //
 */
import 'package:flutter/cupertino.dart';
import 'package:carbon_core/components/alert/carbon_alert_message.dart';
import 'package:carbon_core/components/common/carbon_icon_status.dart';
import 'package:carbon_flutter_demo/ui/components/alert/alert_customization.dart';
import 'package:carbon_flutter_demo/ui/components/alert/alert_enum.dart';
import 'package:carbon_flutter_demo/ui/theme/theme_controller.dart';
import 'package:carbon_flutter_demo/ui/utilities/app_assets.dart';
import 'package:carbon_flutter_demo/ui/utilities/component/status_enum.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

/// Utility class for `AlertCustomization`.
class AlertCustomizationUtils {
  /// Returns the background color based on the alert message status.
  static Color getAlertMessageStatusColor(
    BuildContext context,
    StatusEnum enumStatus,
  ) {
    final theme = CarbonTheme.of(context).colorScheme(context);
    final status = _getStatus(enumStatus);

    switch (status) {
      case Neutral():
        return theme.surfaceSecondary;
      case Accent():
        return theme.surfaceStatusAccentMuted;
      case Positive():
        return theme.surfaceStatusPositiveMuted;
      case Info():
        return theme.surfaceStatusInfoMuted;
      case Warning():
        return theme.surfaceStatusWarningMuted;
      case Negative():
        return theme.surfaceStatusNegativeMuted;
    }
  }

  /// Returns the status color based on the inline alert status.
  static Color getInlineAlertStatusColor(
    BuildContext context,
    StatusEnum enumStatus,
  ) {
    final theme = CarbonTheme.of(context).colorScheme(context);
    final status = _getStatus(enumStatus);

    switch (status) {
      case Neutral():
        return theme.contentDefault;
      case Accent():
        return theme.contentStatusAccent;
      case Positive():
        return theme.contentStatusPositive;
      case Info():
        return theme.contentStatusInfo;
      case Warning():
        return theme.contentStatusWarning;
      case Negative():
        return theme.contentStatusNegative;
    }
  }

  /// Returns the icon status based on the alert message status.
  static CarbonIconStatus getIconStatus(
    BuildContext context,
    AlertCustomizationState customizationState,
    ThemeController themeController,
  ) {
    switch (customizationState.selectedStatus) {
      case StatusEnum.neutral:
        return Neutral(
          icon: customizationState.hasIconStatus
              ? customizationState.isTinted
                    ? AppAssets.icons.assistanceTipsAndTricks(themeController)
                    : AppAssets.icons.icUntintedSquare
              : null,
          tinted: customizationState.isTinted,
          backgroundColor: customizationState.isTinted
              ? null
              : CarbonTheme.of(context)
                    .colorScheme(context)
                    .surfaceBrandPrimary,
        );
      case StatusEnum.accent:
        return Accent(
          icon: customizationState.hasIconStatus
              ? customizationState.isTinted
                    ? AppAssets.icons.assistanceTipsAndTricks(themeController)
                    : AppAssets.icons.icUntintedSquare
              : null,
          tinted: customizationState.isTinted,
          backgroundColor: customizationState.isTinted
              ? null
              : CarbonTheme.of(context)
                    .colorScheme(context)
                    .surfaceBrandPrimary,
        );
      case StatusEnum.negative:
        return Negative();
      case StatusEnum.info:
        return Info();
      case StatusEnum.warning:
        return Warning();
      default:
        return Positive();
    }
  }

  /// Maps the hierarchy enum to `CarbonIconStatus`.
  static CarbonIconStatus _getStatus(StatusEnum status) {
    switch (status) {
      case StatusEnum.neutral:
        return Neutral();
      case StatusEnum.accent:
        return Accent();
      case StatusEnum.negative:
        return Negative();
      case StatusEnum.info:
        return Info();
      case StatusEnum.warning:
        return Warning();
      default:
        return Positive();
    }
  }

  /// Maps the link action position enum to `ActionLayoutEnum`.
  static CarbonAlertMessageActionLayoutEnum getActionLayout(
    ActionLayoutEnum layout,
  ) {
    if (layout == ActionLayoutEnum.bottom) {
      return CarbonAlertMessageActionLayoutEnum.bottom;
    } else if (layout == ActionLayoutEnum.trailing) {
      return CarbonAlertMessageActionLayoutEnum.trailing;
    } else {
      return CarbonAlertMessageActionLayoutEnum.none;
    }
  }

  static bool isNonFunctionalStatus(AlertCustomizationState status) {
    return status.selectedStatus == StatusEnum.accent ||
        status.selectedStatus == StatusEnum.neutral;
  }
}
