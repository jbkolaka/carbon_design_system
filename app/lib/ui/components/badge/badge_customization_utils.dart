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
import 'package:carbon_core/components/badge/carbon_badge.dart';
import 'package:carbon_core/components/common/carbon_icon_status.dart';
import 'package:carbon_flutter_demo/l10n/app_localizations.dart';
import 'package:carbon_flutter_demo/ui/components/badge/badge_customization.dart';
import 'package:carbon_flutter_demo/ui/components/badge/badge_enum.dart';
import 'package:carbon_flutter_demo/ui/theme/theme_controller.dart';
import 'package:carbon_flutter_demo/ui/utilities/app_assets.dart';
import 'package:carbon_flutter_demo/ui/utilities/component/status_enum.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

class BadgeCustomizationUtils {
  /// Maps the hierarchy enum to `CarbonBadgeSize`.
  static CarbonBadgeSize getSize(BadgeEnumSize size) {
    switch (size) {
      case BadgeEnumSize.xsmall:
        return CarbonBadgeSize.xsmall;
      case BadgeEnumSize.small:
        return CarbonBadgeSize.small;
      case BadgeEnumSize.medium:
        return CarbonBadgeSize.medium;
      default:
        return CarbonBadgeSize.large;
    }
  }

  /// Maps the hierarchy enum to `BadgeEnumType`.
  static BadgeEnumType getType(BadgeEnumType type) {
    switch (type) {
      case BadgeEnumType.count:
        return BadgeEnumType.count;
      case BadgeEnumType.icon:
        return BadgeEnumType.icon;
      default:
        return BadgeEnumType.standard;
    }
  }

  /// Maps the hierarchy enum to `CarbonIconStatus`.
  static CarbonIconStatus getStatus(StatusEnum status) {
    switch (status) {
      case StatusEnum.neutral:
        return Neutral();
      case StatusEnum.accent:
        return Accent();
      case StatusEnum.positive:
        return Positive();
      case StatusEnum.info:
        return Info();
      case StatusEnum.warning:
        return Warning();
      default:
        return Negative();
    }
  }

  /// Retrieves the number text to display based on the current customization state.
  static String? getNumberText(BadgeCustomizationState customizationState) {
    final label = customizationState.countText;
    return label.isEmpty ? null : label;
  }

  /// Retrieves the semantics label based on count and status of badge
  static String getSemanticLabel(
    BuildContext context,
    BadgeCustomizationState customizationState,
  ) {
    String? numberText = customizationState.selectedType == BadgeEnumType.count
        ? getNumberText(customizationState)
        : null;
    String baseLabel = '';

    switch (customizationState.selectedStatus) {
      case StatusEnum.neutral:
        baseLabel = context.l10n.app_components_badge_notification_label_a11y;
      case StatusEnum.accent:
        baseLabel = context.l10n.app_components_badge_important_label_a11y;
      case StatusEnum.positive:
        baseLabel = context.l10n.app_components_badge_success_label_a11y;
      case StatusEnum.info:
        baseLabel = context.l10n.app_components_badge_info_label_a11y;
      case StatusEnum.warning:
        baseLabel = context.l10n.app_components_badge_warning_label_a11y;
      case StatusEnum.negative:
        baseLabel = context.l10n.app_components_badge_negative_label_a11y;
    }
    return numberText != null ? '$numberText $baseLabel' : baseLabel;
  }

  /// Determines the Status (icon and color) to display based on the selected status.
  static CarbonIconStatus getIconStatus(
    BuildContext context,
    BadgeCustomizationState customizationState,
    ThemeController themeController,
  ) {
    switch (customizationState.selectedStatus) {
      case StatusEnum.neutral:
        return Neutral(
          icon: customizationState.selectedType == BadgeEnumType.icon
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
          icon: customizationState.selectedType == BadgeEnumType.icon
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
      case StatusEnum.positive:
        return Positive();
      case StatusEnum.info:
        return Info();
      case StatusEnum.warning:
        return Warning();
      default:
        return Negative();
    }
  }

  /// Returns the background color based on the badge status.
  static Color getStatusColor(
    BuildContext context,
    StatusEnum enumStatus,
    bool isEnabled,
  ) {
    final theme = CarbonTheme.of(context).colorScheme(context);

    if (!isEnabled) {
      return theme.actionDisabled;
    }
    final status = getStatus(enumStatus);

    switch (status) {
      case Neutral():
        return theme.surfaceInverseHigh;
      case Accent():
        return theme.surfaceStatusAccentEmphasized;
      case Positive():
        return theme.surfaceStatusPositiveEmphasized;
      case Info():
        return theme.surfaceStatusInfoEmphasized;
      case Warning():
        return theme.surfaceStatusWarningEmphasized;
      case Negative():
        return theme.surfaceStatusNegativeEmphasized;
    }
  }

  /// Returns the icon to display based on the badge type.
  static String? getIcon(
    BadgeCustomizationState? customizationState,
    ThemeController? themeController,
  ) {
    if (customizationState?.selectedType == BadgeEnumType.icon) {
      return AppAssets.icons.functionalSocialAndEngagementHeartRecommend(
        themeController!,
      );
    }
    return null;
  }

  static bool isNonFunctionalStatus(BadgeCustomizationState status) {
    return status.selectedStatus == StatusEnum.accent ||
        status.selectedStatus == StatusEnum.neutral;
  }
}
