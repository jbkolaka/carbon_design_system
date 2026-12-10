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
import 'package:carbon_core/components/button/internal/carbon_button_control_state.dart';
import 'package:carbon_core/components/button/internal/carbon_button_loading_modifier.dart';
import 'package:carbon_core/components/button/carbon_button.dart';
import 'package:carbon_theme_contract/config/carbon_theme_config_model.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

/// Used to apply a border with color, width and radius associated to the appearance
class CarbonButtonBorderModifier {
  static WidgetStateProperty<BorderSide?> resolveBorderColor(
    BuildContext context,
    CarbonButtonAppearance appearance,
    CarbonButtonControlState? buttonState,
  ) {
    return WidgetStateProperty.resolveWith<BorderSide?>((
      Set<WidgetState> states,
    ) {
      if (buttonState == CarbonButtonControlState.loading) {
        return CarbonButtonLoadingModifier.getBorderColor(context, appearance);
      }
      if (states.contains(WidgetState.pressed) ||
          (buttonState != null &&
              buttonState == CarbonButtonControlState.pressed)) {
        return _getPressedBorderColor(context, appearance);
      } else if (states.contains(WidgetState.hovered)) {
        return _getHoverBorderColor(context, appearance);
      } else if (states.contains(WidgetState.disabled)) {
        return _getDisabledBorderColor(context, appearance);
      } else if (states.contains(WidgetState.focused) ||
          (buttonState != null &&
              buttonState == CarbonButtonControlState.focused)) {
        return _getFocusedBorderColor(context, appearance);
      }
      return _getEnabledBorderColor(context, appearance);
    });
  }

  static BorderSide _getFocusedBorderColor(
    BuildContext context,
    CarbonButtonAppearance appearance,
  ) {
    final theme = CarbonTheme.of(context);
    final onColoredSurface = CarbonTheme.isOnColoredSurfaceOf(context);
    if (appearance == CarbonButtonAppearance.defaultAppearance) {
      return BorderSide(
        color: onColoredSurface
            ? theme.componentsTokens(context).buttonMono.colorBorderDefaultFocus
            : theme.componentsTokens(context).button.colorBorderDefaultFocus,
        width: onColoredSurface
            ? theme
                  .componentsTokens(context)
                  .button
                  .borderWidthDefaultInteractionMono
            : theme
                  .componentsTokens(context)
                  .button
                  .borderWidthDefaultInteraction,
      );
    } else {
      return BorderSide.none;
    }
  }

  static BorderSide _getEnabledBorderColor(
    BuildContext context,
    CarbonButtonAppearance appearance,
  ) {
    final theme = CarbonTheme.of(context);
    final onColoredSurface = CarbonTheme.isOnColoredSurfaceOf(context);
    if (appearance == CarbonButtonAppearance.defaultAppearance) {
      return BorderSide(
        color: onColoredSurface
            ? theme
                  .componentsTokens(context)
                  .buttonMono
                  .colorBorderDefaultEnabled
            : theme.componentsTokens(context).button.colorBorderDefaultEnabled,
        width: theme.componentsTokens(context).button.borderWidthDefault,
      );
    } else {
      return BorderSide.none;
    }
  }

  static BorderSide _getHoverBorderColor(
    BuildContext context,
    CarbonButtonAppearance appearance,
  ) {
    final theme = CarbonTheme.of(context);
    final onColoredSurface = CarbonTheme.isOnColoredSurfaceOf(context);
    if (appearance == CarbonButtonAppearance.defaultAppearance) {
      return BorderSide(
        color: onColoredSurface
            ? theme
                  .componentsTokens(context)
                  .buttonMono
                  .colorBorderDefaultEnabled
            : theme.componentsTokens(context).button.colorBorderDefaultHover,
        width: theme
            .componentsTokens(context)
            .button
            .borderWidthDefaultInteraction,
      );
    } else {
      return BorderSide.none;
    }
  }

  static BorderSide _getPressedBorderColor(
    BuildContext context,
    CarbonButtonAppearance appearance,
  ) {
    final theme = CarbonTheme.of(context);
    final onColoredSurface = CarbonTheme.isOnColoredSurfaceOf(context);
    if (appearance == CarbonButtonAppearance.defaultAppearance) {
      return BorderSide(
        color: onColoredSurface
            ? theme
                  .componentsTokens(context)
                  .buttonMono
                  .colorBorderDefaultPressed
            : theme.componentsTokens(context).button.colorBorderDefaultPressed,
        width: theme
            .componentsTokens(context)
            .button
            .borderWidthDefaultInteraction,
      );
    } else {
      return BorderSide.none;
    }
  }

  static BorderSide _getDisabledBorderColor(
    BuildContext context,
    CarbonButtonAppearance appearance,
  ) {
    final theme = CarbonTheme.of(context);
    final onColoredSurface = CarbonTheme.isOnColoredSurfaceOf(context);
    if (appearance == CarbonButtonAppearance.defaultAppearance) {
      return BorderSide(
        color: onColoredSurface
            ? theme
                  .componentsTokens(context)
                  .buttonMono
                  .colorBorderDefaultDisabled
            : theme.componentsTokens(context).button.colorBorderDefaultDisabled,
        width: theme.componentsTokens(context).button.borderWidthDefault,
      );
    } else {
      return BorderSide.none;
    }
  }

  /// Static method to get the border radius for a button based on the border parameter.
  /// Returns a [BorderRadius] object with the appropriate radius value.
  static BorderRadius getBorderRadius(BuildContext context) {
    final button = CarbonTheme.of(context).componentsTokens(context).button;
    final buttonRounded =
        CarbonThemeConfigModel.of(context)?.button?.rounded ?? false;
    switch (buttonRounded) {
      case true:
        return BorderRadius.circular(button.borderRadiusRounded);
      case false:
        return BorderRadius.circular(button.borderRadiusDefault);
    }
  }

  /// Static method to get the border radius for a button in focus state based on the border parameter.
  /// Returns a [BorderRadius] object with the appropriate radius value.
  static BorderRadius getBorderRadiusFocus(BuildContext context) {
    final button = CarbonTheme.of(context).componentsTokens(context).button;
    final buttonRounded =
        CarbonThemeConfigModel.of(context)?.button?.rounded ?? false;
    switch (buttonRounded) {
      case true:
        return BorderRadius.circular(
          button.borderRadiusRounded +
              (CarbonTheme.of(context).borderTokens.widthFocus / 1.2),
        );
      case false:
        return BorderRadius.circular(button.borderRadiusDefault);
    }
  }
}
