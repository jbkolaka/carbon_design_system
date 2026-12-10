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
import 'package:carbon_core/components/button/internal/carbon_button_utils.dart';
import 'package:carbon_core/components/button/carbon_button.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

class CarbonButtonPaddingModifier {
  static EdgeInsetsDirectional getPadding(
    BuildContext context,
    CarbonButtonLayout layout,
    CarbonNavigationButtonLayout? navigationLayout,
    CarbonButtonComponent componentType, {
    CarbonButtonSize size = CarbonButtonSize.defaultSize,
  }) {
    final buttonTokens = CarbonTheme.of(context)
        .componentsTokens(context)
        .button;
    final isNavigationButton =
        componentType == CarbonButtonComponent.navigationButton;
    final isNextLayout =
        isNavigationButton &&
        navigationLayout == CarbonNavigationButtonLayout.next;
    final isPreviousLayout =
        isNavigationButton &&
        navigationLayout == CarbonNavigationButtonLayout.previous;
    switch (layout) {
      case CarbonButtonLayout.iconOnly:
        return EdgeInsetsDirectional.all(buttonTokens.spaceInsetIconOnly(size));
      case CarbonButtonLayout.iconAndText:
        return EdgeInsetsDirectional.only(
          top: buttonTokens.spacePaddingBlock(size),
          end:
              isNextLayout //case navigation button with next layout
              ? buttonTokens.spacePaddingInlineChevronEnd(size)
              : //case navigation button with previous layout or normal button
                buttonTokens.spacePaddingInlineEndIconStart(size),
          bottom: buttonTokens.spacePaddingBlock(size),
          start:
              isNextLayout // case navigation button with next layout
              ? buttonTokens.spacePaddingInlineStartIconEnd(size)
              : isPreviousLayout // case navigation button with previous layout
              ? buttonTokens.spacePaddingInlineChevronStart(size)
              : //normal button
                buttonTokens.spacePaddingInlineIconStart(size),
        );
      case CarbonButtonLayout.textOnly:
        return EdgeInsetsDirectional.symmetric(
          vertical: buttonTokens.spacePaddingBlock(size),
          horizontal: buttonTokens.spacePaddingInlineIconNone(size),
        );
    }
  }
}
