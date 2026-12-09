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

/// Used to apply the right foreground color associated to the appearance and state
class CarbonButtonForegroundModifier {
  static WidgetStateProperty<Color?> resolveForegroundColor(
    BuildContext context,
    CarbonButtonAppearance appearance,
    CarbonButtonControlState? buttonState,
  ) {
    return WidgetStateProperty.resolveWith<Color?>((Set<WidgetState> states) {
      if (buttonState == CarbonButtonControlState.loading) {
        return CarbonButtonLoadingModifier.getColorToken(context, appearance);
      }

      // Handles both Flutter's native pressed state and custom CarbonButton state.
      // `states` is the standard WidgetState set, while `buttonState` is a custom control enum.
      if (states.contains(WidgetState.pressed) ||
          (buttonState != null &&
              buttonState == CarbonButtonControlState.pressed)) {
        return _getPressedForegroundColor(context, appearance);
      } else if (states.contains(WidgetState.hovered)) {
        return _getHoverForegroundColor(context, appearance);
      } else if (states.contains(WidgetState.disabled)) {
        return _getDisabledForegroundColor(context, appearance);
      } else if (states.contains(WidgetState.focused) ||
          (buttonState != null &&
              buttonState == CarbonButtonControlState.focused)) {
        return _getFocusedForegroundColor(context, appearance);
      }
      return _getEnabledForegroundColor(context, appearance);
    });
  }

  static Color _getFocusedForegroundColor(
    BuildContext context,
    CarbonButtonAppearance appearance,
  ) {
    final theme = CarbonTheme.of(context);
    final onColoredSurface = CarbonTheme.isOnColoredSurfaceOf(context);
    switch (appearance) {
      case CarbonButtonAppearance.strong:
        return onColoredSurface
            ? theme.componentsTokens(context).buttonMono.colorContentStrongFocus
            : theme.colorScheme(context).contentOnActionFocus;
      case CarbonButtonAppearance.brand:
        return theme.componentsTokens(context).button.colorContentBrandFocus;
      case CarbonButtonAppearance.minimal:
        return onColoredSurface
            ? theme
                  .componentsTokens(context)
                  .buttonMono
                  .colorContentMinimalFocus
            : theme.componentsTokens(context).button.colorContentMinimalFocus;
      case CarbonButtonAppearance.negative:
        return theme.colorScheme(context).contentOnStatusNegativeEmphasized;
      default:
        return onColoredSurface
            ? theme
                  .componentsTokens(context)
                  .buttonMono
                  .colorContentDefaultFocus
            : theme.componentsTokens(context).button.colorContentDefaultFocus;
    }
  }

  static Color _getEnabledForegroundColor(
    BuildContext context,
    CarbonButtonAppearance appearance,
  ) {
    final theme = CarbonTheme.of(context);
    final onColoredSurface = CarbonTheme.isOnColoredSurfaceOf(context);
    switch (appearance) {
      case CarbonButtonAppearance.strong:
        return onColoredSurface
            ? theme
                  .componentsTokens(context)
                  .buttonMono
                  .colorContentStrongEnabled
            : theme.colorScheme(context).contentOnActionEnabled;
      case CarbonButtonAppearance.brand:
        return theme.componentsTokens(context).button.colorContentBrandEnabled;
      case CarbonButtonAppearance.minimal:
        return onColoredSurface
            ? theme
                  .componentsTokens(context)
                  .buttonMono
                  .colorContentMinimalEnabled
            : theme.componentsTokens(context).button.colorContentMinimalEnabled;
      case CarbonButtonAppearance.negative:
        return theme.colorScheme(context).contentOnStatusNegativeEmphasized;
      default:
        return onColoredSurface
            ? theme
                  .componentsTokens(context)
                  .buttonMono
                  .colorContentDefaultEnabled
            : theme.componentsTokens(context).button.colorContentDefaultEnabled;
    }
  }

  static Color _getHoverForegroundColor(
    BuildContext context,
    CarbonButtonAppearance appearance,
  ) {
    final theme = CarbonTheme.of(context);
    final onColoredSurface = CarbonTheme.isOnColoredSurfaceOf(context);
    switch (appearance) {
      case CarbonButtonAppearance.strong:
        return onColoredSurface
            ? theme.componentsTokens(context).buttonMono.colorContentStrongHover
            : theme.colorScheme(context).contentOnActionHover;
      case CarbonButtonAppearance.brand:
        return theme.componentsTokens(context).button.colorContentBrandHover;
      case CarbonButtonAppearance.minimal:
        return onColoredSurface
            ? theme
                  .componentsTokens(context)
                  .buttonMono
                  .colorContentMinimalHover
            : theme.componentsTokens(context).button.colorContentMinimalHover;
      case CarbonButtonAppearance.negative:
        return theme.colorScheme(context).contentOnStatusNegativeEmphasized;
      default:
        return onColoredSurface
            ? theme
                  .componentsTokens(context)
                  .buttonMono
                  .colorContentDefaultHover
            : theme.componentsTokens(context).button.colorContentDefaultHover;
    }
  }

  static Color _getPressedForegroundColor(
    BuildContext context,
    CarbonButtonAppearance appearance,
  ) {
    final theme = CarbonTheme.of(context);
    final onColoredSurface = CarbonTheme.isOnColoredSurfaceOf(context);
    switch (appearance) {
      case CarbonButtonAppearance.strong:
        return onColoredSurface
            ? theme
                  .componentsTokens(context)
                  .buttonMono
                  .colorContentStrongPressed
            : theme.colorScheme(context).contentOnActionPressed;
      case CarbonButtonAppearance.brand:
        return theme.componentsTokens(context).button.colorContentBrandPressed;
      case CarbonButtonAppearance.minimal:
        return onColoredSurface
            ? theme
                  .componentsTokens(context)
                  .buttonMono
                  .colorContentMinimalPressed
            : theme.componentsTokens(context).button.colorContentMinimalPressed;
      case CarbonButtonAppearance.negative:
        return theme.colorScheme(context).contentOnStatusNegativeEmphasized;
      default:
        return onColoredSurface
            ? theme
                  .componentsTokens(context)
                  .buttonMono
                  .colorContentDefaultPressed
            : theme.componentsTokens(context).button.colorContentDefaultPressed;
    }
  }

  static Color _getDisabledForegroundColor(
    BuildContext context,
    CarbonButtonAppearance appearance,
  ) {
    final theme = CarbonTheme.of(context);
    final onColoredSurface = CarbonTheme.isOnColoredSurfaceOf(context);
    switch (appearance) {
      case CarbonButtonAppearance.strong:
        return onColoredSurface
            ? theme
                  .componentsTokens(context)
                  .buttonMono
                  .colorContentStrongDisabled
            : theme.colorScheme(context).contentOnActionDisabled;
      case CarbonButtonAppearance.brand:
        return theme.colorScheme(context).contentOnActionDisabled;
      case CarbonButtonAppearance.minimal:
        return onColoredSurface
            ? theme
                  .componentsTokens(context)
                  .buttonMono
                  .colorContentMinimalDisabled
            : theme
                  .componentsTokens(context)
                  .button
                  .colorContentMinimalDisabled;
      case CarbonButtonAppearance.negative:
        return theme.colorScheme(context).contentOnActionDisabled;
      default:
        return onColoredSurface
            ? theme
                  .componentsTokens(context)
                  .buttonMono
                  .colorContentDefaultDisabled
            : theme
                  .componentsTokens(context)
                  .button
                  .colorContentDefaultDisabled;
    }
  }
}
