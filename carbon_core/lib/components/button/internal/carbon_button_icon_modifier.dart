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
import 'package:carbon_core/components/button/internal/carbon_button_control_state.dart';
import 'package:carbon_core/components/button/internal/carbon_button_loading_modifier.dart';
import 'package:carbon_core/components/button/carbon_button.dart';
import 'package:carbon_core/components/button/internal/carbon_button_utils.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

/// Class responsible for modifying the icon appearance of an Carbon button based on its state and context.
class CarbonButtonIconModifier {
  final BuildContext context;

  /// Constructor that takes the build context.
  CarbonButtonIconModifier(this.context);

  /// Static method to get the icon color based on button state, appearance.
  static Color getIconColor(
    BuildContext context,
    CarbonButtonControlState states,
    CarbonButtonAppearance appearance,
  ) {
    // Determine icon color based on the current control state.
    switch (states) {
      case CarbonButtonControlState.enabled:
        return _getEnabledIconColor(context, appearance);
      case CarbonButtonControlState.hovered:
        return _getHoverIconColor(context, appearance);
      case CarbonButtonControlState.pressed:
        return _getPressedIconColor(context, appearance);
      case CarbonButtonControlState.disabled:
        return _getDisabledIconColor(context, appearance);
      case CarbonButtonControlState.focused:
        return _getFocusedIconColor(context, appearance);
      case CarbonButtonControlState.loading:
        return CarbonButtonLoadingModifier.getColorToken(context, appearance);
    }
  }

  /// Private static method to get the icon color when the button is enabled.
  static Color _getFocusedIconColor(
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

  /// Private static method to get the icon color when the button is enabled.
  static Color _getEnabledIconColor(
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

  /// Private static method to get the icon color when the button is hovered.
  static Color _getHoverIconColor(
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
        return theme.colorScheme(context).contentOnActionHover;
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

  /// Private static method to get the icon color when the button is pressed.
  static Color _getPressedIconColor(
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
        return theme.colorScheme(context).contentOnActionPressed;
      case CarbonButtonAppearance.minimal:
        return onColoredSurface
            ? theme
                  .componentsTokens(context)
                  .buttonMono
                  .colorContentDefaultPressed
            : theme.componentsTokens(context).button.colorContentDefaultPressed;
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

  /// Private static method to get the icon color when the button is disabled.
  static Color _getDisabledIconColor(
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

  /// Static method to get the icon size based on button layout and size.
  static double getIconSize(
    BuildContext context,
    CarbonButtonLayout layout, {
    CarbonButtonSize size = CarbonButtonSize.defaultSize,
  }) {
    final buttonToken = CarbonTheme.of(context)
        .componentsTokens(context)
        .button;
    switch (layout) {
      case CarbonButtonLayout.iconOnly:
        return buttonToken.sizeIconOnly(size);
      case CarbonButtonLayout.iconAndText:
        return buttonToken.sizeIcon(size);
      case CarbonButtonLayout.textOnly:
        // TODO: Handle this case.
        throw UnimplementedError();
    }
  }
}
