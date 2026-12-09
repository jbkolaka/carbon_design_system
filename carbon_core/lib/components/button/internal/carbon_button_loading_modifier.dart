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
import 'package:carbon_core/components/button/carbon_button.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

class CarbonButtonLoadingModifier {
  final CarbonButtonLayout layout;
  final CarbonButtonAppearance appearance;
  final String? label;

  const CarbonButtonLoadingModifier({
    required this.layout,
    required this.appearance,
    this.label,
  });

  static Color getColorToken(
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
                  .colorContentStrongLoading
            : theme.colorScheme(context).contentOnActionLoading;
      case CarbonButtonAppearance.brand:
        return theme.componentsTokens(context).button.colorContentBrandLoading;
      case CarbonButtonAppearance.minimal:
        return onColoredSurface
            ? theme
                  .componentsTokens(context)
                  .buttonMono
                  .colorContentMinimalLoading
            : theme.componentsTokens(context).button.colorContentMinimalLoading;
      case CarbonButtonAppearance.negative:
        return theme.colorScheme(context).contentOnStatusNegativeEmphasized;
      default:
        return onColoredSurface
            ? theme
                  .componentsTokens(context)
                  .buttonMono
                  .colorContentDefaultLoading
            : theme.colorScheme(context).actionLoading;
    }
  }

  static Color? getBackgroundToken(
    BuildContext context,
    CarbonButtonAppearance appearance,
  ) {
    final theme = CarbonTheme.of(context);
    final onColoredSurface = CarbonTheme.isOnColoredSurfaceOf(context);
    switch (appearance) {
      case CarbonButtonAppearance.strong:
        return onColoredSurface
            ? theme.componentsTokens(context).buttonMono.colorBgStrongLoading
            : theme.colorScheme(context).actionLoading;
      case CarbonButtonAppearance.brand:
        return theme.componentsTokens(context).button.colorBgBrandLoading;
      case CarbonButtonAppearance.minimal:
        return null;
      case CarbonButtonAppearance.negative:
        return theme.colorScheme(context).actionNegativeLoading;
      default:
        return onColoredSurface
            ? theme.componentsTokens(context).buttonMono.colorBgDefaultLoading
            : theme.componentsTokens(context).button.colorBgDefaultLoading;
    }
  }

  static BorderSide getBorderColor(
    BuildContext context,
    CarbonButtonAppearance appearance,
  ) {
    final theme = CarbonTheme.of(context);
    final onColoredSurface = CarbonTheme.isOnColoredSurfaceOf(context);
    if (appearance == CarbonButtonAppearance.defaultAppearance) {
      return onColoredSurface
          ? BorderSide(
              color: theme
                  .componentsTokens(context)
                  .buttonMono
                  .colorBorderDefaultLoading,
              width: theme
                  .componentsTokens(context)
                  .button
                  .borderWidthDefaultInteraction,
            )
          : BorderSide(
              color: theme
                  .componentsTokens(context)
                  .button
                  .colorBorderDefaultLoading,
              width: theme
                  .componentsTokens(context)
                  .button
                  .borderWidthDefaultInteraction,
            );
    } else {
      return BorderSide.none;
    }
  }
}
