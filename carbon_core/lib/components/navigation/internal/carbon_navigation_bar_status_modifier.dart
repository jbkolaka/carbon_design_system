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
import 'package:carbon_core/components/navigation/internal/carbon_navigation_bar_state.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:carbon_theme_contract/theme/utilities/theme_utils.dart';

class CarbonNavigationBarStatusModifier {
  final BuildContext context;

  CarbonNavigationBarStatusModifier(this.context);

  /// Returns the content color (icon and label) for a navigation destination,
  /// based on its interaction [state] and whether it is [isSelected].
  Color getTextIconItemColor(
    CarbonNavigationBarControlState state, [
    bool isSelected = false,
  ]) {
    final barTheme = CarbonTheme.of(context).componentsTokens(context).bar;
    final colorTokens = CarbonTheme.of(context)
        .colorScheme(context)
        .colorTokens;

    switch (state) {
      case CarbonNavigationBarControlState.enabled:
        return isSelected
            ? barTheme.colorContentSelectedEnabled
            : ThemeUtils.isDarkTheme(context) == false
            ? colorTokens.contentColorTokens.contentMutedLight
            : colorTokens.contentColorTokens.contentMutedDark;
      case CarbonNavigationBarControlState.hovered:
        return isSelected
            ? barTheme.colorContentSelectedHover
            : barTheme.colorContentUnselectedHover;
      case CarbonNavigationBarControlState.focused:
        return isSelected
            ? barTheme.colorContentSelectedFocus
            : barTheme.colorContentUnselectedFocus;
      case CarbonNavigationBarControlState.pressed:
        return isSelected
            ? barTheme.colorContentSelectedPressed
            : barTheme.colorContentUnselectedPressed;
    }
  }

  /// Returns the Material 3 "active indicator" and/or overlay color for a navigation destination,
  /// based on its interaction [state] and whether it is [isSelected].
  ///
  /// Note: in Material 3, `indicatorColor` paints the selected indicator behind the destination,
  /// while `overlayColor` is the transient pressed/hovered/focused overlay shown during interactions.
  Color getMaterialIndicatorBarColor(
    CarbonNavigationBarControlState state, [
    bool isSelected = false,
  ]) {
    final barTheme = CarbonTheme.of(context).componentsTokens(context).bar;
    switch (state) {
      case CarbonNavigationBarControlState.enabled:
        return isSelected
            ? barTheme.colorCurrentIndicatorAndroidSelectedEnabled
            : barTheme.colorCurrentIndicatorAndroidUnselectedDisabled;
      case CarbonNavigationBarControlState.hovered:
        return isSelected
            ? barTheme.colorCurrentIndicatorAndroidSelectedHover
            : barTheme.colorCurrentIndicatorAndroidUnselectedHover;
      case CarbonNavigationBarControlState.focused:
        return isSelected
            ? barTheme.colorCurrentIndicatorAndroidSelectedFocus
            : barTheme.colorCurrentIndicatorAndroidUnselectedFocus;
      case CarbonNavigationBarControlState.pressed:
        return isSelected
            ? barTheme.colorCurrentIndicatorAndroidSelectedPressed
            : barTheme.colorCurrentIndicatorAndroidUnselectedPressed;
    }
  }

  /// Returns the custom top indicator color (the small bar shown above the icon when selected),
  /// derived from the destination interaction [state].
  Color getIndicatorBarColor(CarbonNavigationBarControlState state) {
    final barTheme = CarbonTheme.of(context).componentsTokens(context).bar;
    switch (state) {
      case CarbonNavigationBarControlState.enabled:
        return barTheme.colorCurrentIndicatorCustomSelectedEnabled.withValues(
          alpha: barTheme.opacityCurrentIndicatorCustom,
        );
      case CarbonNavigationBarControlState.hovered:
        return barTheme.colorCurrentIndicatorCustomSelectedHover.withValues(
          alpha: barTheme.opacityCurrentIndicatorCustom,
        );
      case CarbonNavigationBarControlState.focused:
        return barTheme.colorCurrentIndicatorCustomSelectedFocus.withValues(
          alpha: barTheme.opacityCurrentIndicatorCustom,
        );
      case CarbonNavigationBarControlState.pressed:
        return barTheme.colorCurrentIndicatorCustomSelectedPressed.withValues(
          alpha: barTheme.opacityCurrentIndicatorCustom,
        );
    }
  }
}
