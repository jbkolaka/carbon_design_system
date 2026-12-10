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
import 'package:carbon_theme_contract/carbon_theme.dart';

/// Used to apply the right background color associated to the appearance and style
class CarbonButtonBackgroundModifier {
  static WidgetStateProperty<Color?> resolveBackgroundColor(
    BuildContext context,
    CarbonButtonAppearance appearance,
    CarbonButtonControlState? buttonState,
  ) {
    return WidgetStateProperty.resolveWith<Color?>((Set<WidgetState> states) {
      if (buttonState == CarbonButtonControlState.loading) {
        return CarbonButtonLoadingModifier.getBackgroundToken(
          context,
          appearance,
        );
      }

      // Handles both Flutter's native pressed state and custom CarbonButton state.
      // `states` is the standard WidgetState set, while `buttonState` is a custom control enum.
      if (states.contains(WidgetState.pressed) ||
          (buttonState != null &&
              buttonState == CarbonButtonControlState.pressed)) {
        return _getPressedColor(context, appearance);
      } else if (states.contains(WidgetState.hovered)) {
        return _getHoverColor(context, appearance);
      } else if (states.contains(WidgetState.disabled)) {
        return _getDisabledColor(context, appearance);
      } else if (states.contains(WidgetState.focused) ||
          (buttonState != null &&
              buttonState == CarbonButtonControlState.focused)) {
        return _getFocusedColor(context, appearance);
      }

      return _getEnabledColor(context, appearance);
    });
  }

  static Color? _getFocusedColor(
    BuildContext context,
    CarbonButtonAppearance appearance,
  ) {
    final theme = CarbonTheme.of(context);
    final onColoredSurface = CarbonTheme.isOnColoredSurfaceOf(context);
    switch (appearance) {
      case CarbonButtonAppearance.strong:
        return onColoredSurface
            ? theme.componentsTokens(context).buttonMono.colorBgStrongFocus
            : theme.colorScheme(context).actionFocus;
      case CarbonButtonAppearance.brand:
        return theme.componentsTokens(context).button.colorBgBrandFocus;
      case CarbonButtonAppearance.minimal:
        return onColoredSurface
            ? theme.componentsTokens(context).buttonMono.colorBgMinimalFocus
            : theme.componentsTokens(context).button.colorBgMinimalFocus;
      case CarbonButtonAppearance.negative:
        return theme.colorScheme(context).actionNegativeFocus;
      default:
        return onColoredSurface
            ? theme.componentsTokens(context).buttonMono.colorBgDefaultFocus
            : theme.componentsTokens(context).button.colorBgDefaultFocus;
    }
  }

  static Color? _getEnabledColor(
    BuildContext context,
    CarbonButtonAppearance appearance,
  ) {
    final theme = CarbonTheme.of(context);
    final onColoredSurface = CarbonTheme.isOnColoredSurfaceOf(context);
    switch (appearance) {
      case CarbonButtonAppearance.strong:
        return onColoredSurface
            ? theme.componentsTokens(context).buttonMono.colorBgStrongEnabled
            : theme.colorScheme(context).actionEnabled;
      case CarbonButtonAppearance.brand:
        return theme.componentsTokens(context).button.colorBgBrandEnabled;
      case CarbonButtonAppearance.minimal:
        return null;
      case CarbonButtonAppearance.negative:
        return theme.colorScheme(context).actionNegativeEnabled;
      default:
        return onColoredSurface
            ? theme.componentsTokens(context).buttonMono.colorBgDefaultEnabled
            : theme.componentsTokens(context).button.colorBgDefaultEnabled;
    }
  }

  static Color? _getHoverColor(
    BuildContext context,
    CarbonButtonAppearance appearance,
  ) {
    final theme = CarbonTheme.of(context);
    final onColoredSurface = CarbonTheme.isOnColoredSurfaceOf(context);
    switch (appearance) {
      case CarbonButtonAppearance.strong:
        return onColoredSurface
            ? theme.componentsTokens(context).buttonMono.colorBgStrongHover
            : theme.colorScheme(context).actionHover;
      case CarbonButtonAppearance.brand:
        return theme.componentsTokens(context).button.colorBgBrandHover;
      case CarbonButtonAppearance.minimal:
        return onColoredSurface
            ? theme.componentsTokens(context).buttonMono.colorBgMinimalHover
            : theme.componentsTokens(context).button.colorBgMinimalHover;
      case CarbonButtonAppearance.negative:
        return theme.colorScheme(context).actionNegativeHover;
      default:
        return onColoredSurface
            ? theme.componentsTokens(context).buttonMono.colorBgDefaultHover
            : theme.componentsTokens(context).button.colorBgDefaultHover;
    }
  }

  static Color? _getPressedColor(
    BuildContext context,
    CarbonButtonAppearance appearance,
  ) {
    final theme = CarbonTheme.of(context);
    final onColoredSurface = CarbonTheme.isOnColoredSurfaceOf(context);
    switch (appearance) {
      case CarbonButtonAppearance.strong:
        return onColoredSurface
            ? theme.componentsTokens(context).buttonMono.colorBgStrongPressed
            : theme.colorScheme(context).actionPressed;
      case CarbonButtonAppearance.brand:
        return theme.componentsTokens(context).button.colorBgBrandPressed;
      case CarbonButtonAppearance.minimal:
        return onColoredSurface
            ? theme.componentsTokens(context).buttonMono.colorBgMinimalPressed
            : theme.componentsTokens(context).button.colorBgMinimalPressed;
      case CarbonButtonAppearance.negative:
        return theme.colorScheme(context).actionNegativePressed;
      default:
        return onColoredSurface
            ? theme.componentsTokens(context).buttonMono.colorBgDefaultPressed
            : theme.componentsTokens(context).button.colorBgDefaultPressed;
    }
  }

  static Color? _getDisabledColor(
    BuildContext context,
    CarbonButtonAppearance appearance,
  ) {
    final theme = CarbonTheme.of(context);
    final onColoredSurface = CarbonTheme.isOnColoredSurfaceOf(context);
    switch (appearance) {
      case CarbonButtonAppearance.strong:
        return onColoredSurface
            ? theme.componentsTokens(context).buttonMono.colorBgStrongDisabled
            : theme.colorScheme(context).actionDisabled;
      case CarbonButtonAppearance.brand:
        return theme.colorScheme(context).actionDisabled;
      case CarbonButtonAppearance.minimal:
        return null;
      case CarbonButtonAppearance.negative:
        return theme.colorScheme(context).actionDisabled;
      default:
        return onColoredSurface
            ? theme.componentsTokens(context).buttonMono.colorBgDefaultDisabled
            : theme.componentsTokens(context).button.colorBgDefaultDisabled;
    }
  }
}
