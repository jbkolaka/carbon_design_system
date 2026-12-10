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
import 'package:carbon_core/components/link/internal/carbon_link_control_state.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

/// Used to apply the right background color associated to the status
class CarbonLinkStatusModifier {
  final BuildContext context;

  CarbonLinkStatusModifier(this.context);

  /// Returns the text a nd icon color based on the link status.
  Color getTextAndIconColor(CarbonLinkControlState state) {
    final linkTheme = CarbonTheme.of(context).componentsTokens(context).link;
    final linkMonoTheme = CarbonTheme.of(context)
        .componentsTokens(context)
        .linkMono;
    final onColoredSurface = CarbonTheme.isOnColoredSurfaceOf(context);

    switch (state) {
      case CarbonLinkControlState.enabled:
        return onColoredSurface
            ? linkMonoTheme.colorContentEnabled
            : linkTheme.colorContentEnabled;
      case CarbonLinkControlState.hovered:
        return onColoredSurface
            ? linkMonoTheme.colorContentHover
            : linkTheme.colorContentHover;
      case CarbonLinkControlState.focused:
        return onColoredSurface
            ? linkMonoTheme.colorContentFocus
            : linkTheme.colorContentFocus;
      case CarbonLinkControlState.pressed:
        return onColoredSurface
            ? linkMonoTheme.colorContentPressed
            : linkTheme.colorContentPressed;
      case CarbonLinkControlState.disabled:
        return onColoredSurface
            ? linkMonoTheme.colorContentDisabled
            : CarbonTheme.of(context).colorScheme(context).contentDisabled;
    }
  }

  /// Return the arrow color based on link status
  Color getArrowColor(CarbonLinkControlState state) {
    final linkTheme = CarbonTheme.of(context).componentsTokens(context).link;
    final linkMonoTheme = CarbonTheme.of(context)
        .componentsTokens(context)
        .linkMono;
    final onColoredSurface = CarbonTheme.isOnColoredSurfaceOf(context);

    switch (state) {
      case CarbonLinkControlState.enabled:
        return onColoredSurface
            ? linkMonoTheme.colorContentEnabled
            : linkTheme.colorChevronEnabled;
      case CarbonLinkControlState.hovered:
        return onColoredSurface
            ? linkMonoTheme.colorContentHover
            : linkTheme.colorContentHover;
      case CarbonLinkControlState.focused:
        return onColoredSurface
            ? linkMonoTheme.colorContentFocus
            : linkTheme.colorContentFocus;
      case CarbonLinkControlState.pressed:
        return onColoredSurface
            ? linkMonoTheme.colorContentPressed
            : linkTheme.colorContentPressed;
      case CarbonLinkControlState.disabled:
        return onColoredSurface
            ? linkMonoTheme.colorContentDisabled
            : CarbonTheme.of(context).colorScheme(context).actionDisabled;
    }
  }
}
