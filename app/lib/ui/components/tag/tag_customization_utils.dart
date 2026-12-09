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

import 'package:flutter/widgets.dart';
import 'package:carbon_core/components/common/carbon_icon_status.dart';
import 'package:carbon_core/components/tag/carbon_tag.dart';
import 'package:carbon_flutter_demo/ui/components/tag/tag_customization.dart';
import 'package:carbon_flutter_demo/ui/components/tag/tag_enum.dart';
import 'package:carbon_flutter_demo/ui/theme/theme_controller.dart';
import 'package:carbon_flutter_demo/ui/utilities/app_assets.dart';
import 'package:carbon_flutter_demo/ui/utilities/component/status_enum.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:carbon_theme_contract/theme/scheme/color/carbon_color_scheme.dart';

/// Utility class to map tag customization options to corresponding CarbonTag attributes.
///
/// This class provides static methods to convert customization enums into the appropriate
/// [CarbonTag] properties. It includes methods for determining the tag layout based on the input enum values.
/// These methods help in translating
/// user-selected options into code that is used for tag customization and rendering.

class TagCustomizationUtils {
  /// Maps the layout enum to `CarbonTagLayout`.
  static CarbonTagLayout getLayout(Object layout) {
    switch (layout) {
      case TagEnumLayout.iconAndText:
        return CarbonTagLayout.textAndIcon;
      case TagEnumLayout.bulletAndText:
        return CarbonTagLayout.textAndBullet;
      default:
        return CarbonTagLayout.textOnly;
    }
  }

  static bool isBullet(TagEnumLayout layout) {
    if (layout == TagEnumLayout.bulletAndText) {
      return true;
    } else {
      return false;
    }
  }

  /// Determines the icon to display based on the selected layout.
  static String? getIcon(
    TagCustomizationState? customizationState,
    ThemeController themeController,
  ) {
    if (customizationState?.selectedLayout == TagEnumLayout.iconAndText &&
        (customizationState?.selectedStatus == StatusEnum.accent ||
            customizationState?.selectedStatus == StatusEnum.neutral)) {
      return AppAssets.icons.functionalSocialAndEngagementHeartRecommend(
        themeController,
      );
    }
    return null;
  }

  /// Determines the text to display based on the selected layout.
  static String getText(TagCustomizationState customizationState) {
    return customizationState.labelText;
  }

  /// Maps the appearance enum to `CarbonTagAppearance`.
  static CarbonTagAppearance getAppearance(TagEnumAppearance appearance) {
    switch (appearance) {
      case TagEnumAppearance.muted:
        return CarbonTagAppearance.muted;
      default:
        return CarbonTagAppearance.emphasized;
    }
  }

  /// Maps the appearance enum to `CarbonIconStatus`.
  static CarbonIconStatus _getStatus(StatusEnum status) {
    switch (status) {
      case StatusEnum.accent:
        return Accent();
      case StatusEnum.info:
        return Info();
      case StatusEnum.negative:
        return Negative();
      case StatusEnum.positive:
        return Positive();
      case StatusEnum.warning:
        return Warning();
      default:
        return Neutral();
    }
  }

  /// Maps the size enum to `CarbonTagSize`.
  static CarbonTagSize getSize(Object size) {
    switch (size) {
      case TagEnumSize.small:
        return CarbonTagSize.small;
      default:
        return CarbonTagSize.defaultSize;
    }
  }

  /// Returns the background color based on the tag status.
  static Color? getStatusColor(
    BuildContext context,
    TagCustomizationState customizationState,
    StatusEnum enumStatus,
    bool isEnabled,
  ) {
    final colorTheme = CarbonTheme.of(context).colorScheme(context);

    if (!isEnabled) {
      return colorTheme.actionDisabled;
    }
    final appearance = getAppearance(customizationState.selectedAppearance);
    final isEmphasized = appearance == CarbonTagAppearance.emphasized;
    final status = _getStatus(enumStatus);

    return switch (status) {
      Neutral() => _getNeutralStatusColor(context, isEmphasized, colorTheme),
      Accent() => _getAccentStatusColor(context, isEmphasized, colorTheme),
      Positive() => _getPositiveStatusColor(context, isEmphasized, colorTheme),
      Info() => _getInfoStatusColor(context, isEmphasized, colorTheme),
      Warning() => _getWarningStatusColor(context, isEmphasized, colorTheme),
      Negative() => _getNegativeStatusColor(context, isEmphasized, colorTheme),
    };
  }

  /// Returns the background color for the **neutral** status.
  static Color _getNeutralStatusColor(
    BuildContext context,
    bool isEmphasized,
    CarbonColorScheme colorTheme,
  ) {
    final theme = CarbonTheme.of(context).colorScheme(context);
    return isEmphasized ? theme.surfaceInverseHigh : theme.surfaceSecondary;
  }

  /// Returns the background color for the **accent** status.
  static Color _getAccentStatusColor(
    BuildContext context,
    bool isEmphasized,
    CarbonColorScheme colorTheme,
  ) {
    final theme = CarbonTheme.of(context).colorScheme(context);
    return isEmphasized
        ? theme.surfaceStatusAccentEmphasized
        : theme.surfaceStatusAccentMuted;
  }

  /// Returns the background color for the **positive** status.
  static Color _getPositiveStatusColor(
    BuildContext context,
    bool isEmphasized,
    CarbonColorScheme colorTheme,
  ) {
    return isEmphasized
        ? colorTheme.surfaceStatusPositiveEmphasized
        : colorTheme.surfaceStatusPositiveMuted;
  }

  /// Returns the background color for the **info** status.
  static Color _getInfoStatusColor(
    BuildContext context,
    bool isEmphasized,
    CarbonColorScheme colorTheme,
  ) {
    return isEmphasized
        ? colorTheme.surfaceStatusInfoEmphasized
        : colorTheme.surfaceStatusInfoMuted;
  }

  /// Returns the background color for the **warning** status.
  static Color _getWarningStatusColor(
    BuildContext context,
    bool isEmphasized,
    CarbonColorScheme colorTheme,
  ) {
    return isEmphasized
        ? colorTheme.surfaceStatusWarningEmphasized
        : colorTheme.surfaceStatusWarningMuted;
  }

  /// Returns the background color for the **negative** status.
  static Color _getNegativeStatusColor(
    BuildContext context,
    bool isEmphasized,
    CarbonColorScheme colorTheme,
  ) {
    return isEmphasized
        ? colorTheme.surfaceStatusNegativeEmphasized
        : colorTheme.surfaceStatusNegativeMuted;
  }

  /// Determines the icon to display based on the selected status.
  static CarbonIconStatus getIconStatus(
    BuildContext context,
    TagCustomizationState customizationState,
    ThemeController themeController,
  ) {
    switch (customizationState.selectedStatus) {
      case StatusEnum.neutral:
        return Neutral(
          icon: customizationState.selectedLayout == TagEnumLayout.iconAndText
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
          icon: customizationState.selectedLayout == TagEnumLayout.iconAndText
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

  static bool isNonFunctionalStatus(TagCustomizationState status) {
    return status.selectedStatus == StatusEnum.accent ||
        status.selectedStatus == StatusEnum.neutral;
  }
}
