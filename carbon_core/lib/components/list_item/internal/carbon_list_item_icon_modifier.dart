/*
 * // Software Name: Carbon Design System Flutter
 * // SPDX-FileCopyrightText: Copyright (c) IBM Corp.
 * // SPDX-License-Identifier: Apache-2.0
 *
 * // This software is distributed under the Apache-2.0 license,
 * // the text of which is available at https://www.apache.org/licenses/LICENSE-2.0
 * // or see the "LICENSE" file for more details.
 *
 * // Software description: Flutter library of reusable graphical components
 *
 */

/// @nodoc
library;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:carbon_core/components/common/carbon_icon_status.dart';
import 'package:carbon_core/components/list_item/internal/carbon_list_item_types.dart';
import 'package:carbon_core/components/utilities/app_assets.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:carbon_theme_contract/theme/scheme/color/carbon_color_scheme.dart';

/// Modifier class that handles icon color and icon asset resolution
/// for [CarbonListItem] leading and trailing icon slots based on [CarbonIconStatus].
class CarbonListItemIconModifier {
  final BuildContext context;

  CarbonListItemIconModifier(this.context);

  /// Returns the icon color for a given [CarbonIconStatus] from the provided [colorScheme].
  Color _statusIconColor(CarbonIconStatus status, CarbonColorScheme colorScheme) =>
      switch (status) {
        Neutral() => colorScheme.contentDefault,
        Accent() => colorScheme.contentStatusAccent,
        Positive() => colorScheme.contentStatusPositive,
        Info() => colorScheme.contentStatusInfo,
        Warning() => colorScheme.contentDefault,
        Negative() => colorScheme.contentStatusNegative,
      };

  /// Returns the fixed icon asset path for the given status.
  /// Returns `null` for [Neutral] and [Accent] where the icon is user-defined.
  String? getStatusIcon(CarbonIconStatus status) => switch (status) {
    Positive() => AppAssets.icons.componentAlertTickConfirmationFill,
    Info() => AppAssets.icons.componentAlertInformationFill,
    Warning() => AppAssets.icons.componentAlertWarningExternalShape,
    Negative() => AppAssets.icons.componentAlertImportantFill,
    // Neutral and Accent icons are user-defined, not fixed.
    _ => null,
  };

  /// Builds the status icon widget for the list item leading or trailing slot.
  ///
  /// - [size] controls the rendered dimensions using token values. Defaults to
  ///   [CarbonListItemIconSize.medium].
  /// - [tinted] controls whether a color filter is applied. Set to `false` to
  ///   preserve the original colors of multicolor icons.
  /// - When [enable] is `false`, all color is overridden with [contentDisabled]
  ///   so the icon appears uniformly dimmed regardless of status.
  Widget buildIcon(
    CarbonIconStatus iconStatus, {
    bool enable = true,
    CarbonListItemAssetSize size = CarbonListItemAssetSize.medium,
  }) {
    return _buildIconStatus(iconStatus, enable: enable, size: size);
  }

  Widget _buildIconStatus(
    CarbonIconStatus status, {
    bool enable = true,
    CarbonListItemAssetSize size = CarbonListItemAssetSize.medium,
  }) {
    final nonFunctionalIcon = status.nonFunctionalIcon;
    final functionalIcon = getStatusIcon(status);
    final theme = CarbonTheme.of(context);
    final iconTokens = theme.componentsTokens(context).icon;
    final packageName = theme.packageName;
    final colorScheme = theme.colorScheme(context);

    final iconColor = enable
        ? _statusIconColor(status, colorScheme)
        : colorScheme.contentDisabled;

    final double scaledSize = MediaQuery.textScalerOf(
      context,
    ).scale(size.value(context));

    if (status is Warning && enable) {
      return Stack(
        alignment: Alignment.center,
        children: [
          SvgPicture.asset(
            AppAssets.icons.componentAlertWarningExternalShape,
            excludeFromSemantics: true,
            width: scaledSize,
            height: scaledSize,
            fit: BoxFit.contain,
            colorFilter: ColorFilter.mode(
              iconTokens.colorContentStatusWarningExternalShape,
              BlendMode.srcIn,
            ),
            package: packageName,
          ),
          SvgPicture.asset(
            AppAssets.icons.componentAlertWarningInternalShape,
            excludeFromSemantics: true,
            width: scaledSize,
            height: scaledSize,
            fit: BoxFit.contain,
            colorFilter: ColorFilter.mode(
              iconTokens.colorContentStatusWarningInternalShape,
              BlendMode.srcIn,
            ),
            package: packageName,
          ),
        ],
      );
    }

    return Container(
      color: nonFunctionalIcon != null && !status.isTinted
          ? status.getBackgroundColor
          : null,
      child: SvgPicture.asset(
        functionalIcon ?? nonFunctionalIcon ?? '',
        matchTextDirection: nonFunctionalIcon != null,
        excludeFromSemantics: true,
        package: functionalIcon != null ? packageName : null,
        width: scaledSize,
        height: scaledSize,
        fit: BoxFit.contain,
        colorFilter: status.isTinted
            ? ColorFilter.mode(iconColor, BlendMode.srcIn)
            : null,
      ),
    );
  }
}
