//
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

import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/svg.dart';
import 'package:carbon_core/components/badge/carbon_badge.dart';
import 'package:carbon_core/components/button/internal/carbon_button_control_state.dart';
import 'package:carbon_core/components/button/internal/carbon_button_icon_modifier.dart';
import 'package:carbon_core/components/button/internal/carbon_button_style_modifier.dart';
import 'package:carbon_core/components/button/carbon_button.dart';
import 'package:carbon_core/components/common/carbon_icon_status.dart';
import 'package:carbon_core/components/top_bar/carbon_top_bar.dart';
import 'package:carbon_core/components/utilities/badge_border_utils.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_button_tokens.dart';

/// Builds an icon button with optional badge, wrapped with semantics for accessibility.
///
/// This widget creates an IconButton styled according to the provided layout, appearance,
/// and control state. It also integrates badge display if provided.
///
Widget buildIconBadgeButton(
  BuildContext context,
  CarbonButtonLayout layout,
  CarbonButtonAppearance appearance,
  CarbonButtonControlState buttonState,
  Function()? onPressed,
  String? icon,
  CarbonTopBarActionBadge? badge,
  String? package,
) {
  return MergeSemantics(
    child: Semantics(
      child: IconButton(
        style: CarbonButtonStyleModifier.buildButtonStyle(
          context,
          appearance: appearance,
          layout: layout,
          buttonState: buttonState,
          componentType: CarbonButtonComponent.defaultButton,
        ),
        onPressed: onPressed,
        icon: _buildIconWithBadge(
          context,
          icon!,
          appearance,
          layout,
          buttonState,
          badge,
          package,
        ),
      ),
    ),
  );
}

/// Builds an icon widget with an optional badge overlay.
///
/// This function creates an SVG icon with specified size and color based on the control state
/// and appearance. If a badge is provided, it overlays the icon with the badge.
///
Widget _buildIconWithBadge(
  BuildContext context,
  String assetName,
  CarbonButtonAppearance appearance,
  CarbonButtonLayout layout,
  CarbonButtonControlState buttonState,
  CarbonTopBarActionBadge? badge,
  String? package,
) {
  final widgetIcon = SvgPicture.asset(
    excludeFromSemantics: true,
    package: package,
    assetName,
    fit: BoxFit.contain,
    matchTextDirection: true,
    width: CarbonButtonIconModifier.getIconSize(context, layout),
    height: CarbonButtonIconModifier.getIconSize(context, layout),
    colorFilter: ColorFilter.mode(
      CarbonButtonIconModifier.getIconColor(context, buttonState, appearance),
      BlendMode.srcIn,
    ),
  );

  // Wrap icon with badge if provided
  return badge != null
      ? buildBadgeWithBorder(
          context: context,
          hasCount: badge.hasCount,
          child: badge.hasCount
              ? CarbonBadge.count(
                  semanticsLabel: badge.contentDescription,
                  label: badge.count.toString(),
                  status: Negative(),
                  size: CarbonBadgeSize.medium,
                  child: widgetIcon,
                )
              : CarbonBadge.standard(
                  semanticsLabel: badge.contentDescription,
                  status: Negative(),
                  size: CarbonBadgeSize.xsmall,
                  child: widgetIcon,
                ),
        )
      : widgetIcon;
}

/// Returns the default chevron icon path based on layout
String getDefaultChevronIcon(CarbonNavigationButtonLayout layout) {
  switch (layout) {
    case CarbonNavigationButtonLayout.next:
      return 'assets/component/button/next.svg';
    case CarbonNavigationButtonLayout.previous:
      return 'assets/component/button/previous.svg';
  }
}

/// Resolves the [CarbonButtonTokens] size-dependent values (min size, paddings, icon size, …)
/// based on the given [CarbonButtonSize], since Tokenator generates a `Default` and a `Small`
/// variant for each of these tokens.
extension CarbonButtonSizeTokens on CarbonButtonTokens {
  double sizeMinWidth(CarbonButtonSize size) =>
      size == CarbonButtonSize.small ? sizeMinWidthSmall : sizeMinWidthDefault;

  double sizeMinHeight(CarbonButtonSize size) => size == CarbonButtonSize.small
      ? sizeMinHeightSmall
      : sizeMinHeightDefault;

  double sizeIcon(CarbonButtonSize size) =>
      size == CarbonButtonSize.small ? sizeIconSmall : sizeIconDefault;

  double sizeIconOnly(CarbonButtonSize size) =>
      size == CarbonButtonSize.small ? sizeIconOnlySmall : sizeIconOnlyDefault;

  double sizeMaxIconOnly(CarbonButtonSize size) =>
      size == CarbonButtonSize.small
      ? sizeMaxSizeIconOnlySmall
      : sizeMaxSizeIconOnlyDefault;

  double sizeProgressIndicator(CarbonButtonSize size) =>
      size == CarbonButtonSize.small
      ? sizeProgressIndicatorSmall
      : sizeProgressIndicatorDefault;

  double spaceProgressIndicator(CarbonButtonSize size) =>
      size == CarbonButtonSize.small
      ? spaceInsetProgressIndicatorOnlySmall
      : spaceInsetProgressIndicatorOnlyDefault;

  double spaceColumnGapIcon(CarbonButtonSize size) =>
      size == CarbonButtonSize.small
      ? spaceColumnGapIconSmall
      : spaceColumnGapIconDefault;

  double spaceColumnGapChevron(CarbonButtonSize size) =>
      size == CarbonButtonSize.small
      ? spaceColumnGapChevronSmall
      : spaceColumnGapChevronDefault;

  double spaceInsetIconOnly(CarbonButtonSize size) =>
      size == CarbonButtonSize.small
      ? spaceInsetIconOnlySmall
      : spaceInsetIconOnlyDefault;

  double spacePaddingBlock(CarbonButtonSize size) =>
      size == CarbonButtonSize.small
      ? spacePaddingBlockSmall
      : spacePaddingBlockDefault;

  double spacePaddingInlineChevronEnd(CarbonButtonSize size) =>
      size == CarbonButtonSize.small
      ? spacePaddingInlineChevronEndSmall
      : spacePaddingInlineChevronEndDefault;

  double spacePaddingInlineChevronStart(CarbonButtonSize size) =>
      size == CarbonButtonSize.small
      ? spacePaddingInlineChevronStartSmall
      : spacePaddingInlineChevronStartDefault;

  double spacePaddingInlineEndIconStart(CarbonButtonSize size) =>
      size == CarbonButtonSize.small
      ? spacePaddingInlineEndIconStartSmall
      : spacePaddingInlineEndIconStartDefault;

  double spacePaddingInlineIconNone(CarbonButtonSize size) =>
      size == CarbonButtonSize.small
      ? spacePaddingInlineIconNoneSmall
      : spacePaddingInlineIconNoneDefault;

  double spacePaddingInlineIconStart(CarbonButtonSize size) =>
      size == CarbonButtonSize.small
      ? spacePaddingInlineIconStartSmall
      : spacePaddingInlineIconStartDefault;

  double spacePaddingInlineStartIconEnd(CarbonButtonSize size) =>
      size == CarbonButtonSize.small
      ? spacePaddingInlineStartIconEndSmall
      : spacePaddingInlineStartIconEndDefault;
}
