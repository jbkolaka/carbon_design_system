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
import 'package:carbon_global_raw_tokens/color_raw_tokens.dart';
import 'package:carbon_core/components/button/internal/carbon_button_background_modifier.dart';
import 'package:carbon_core/components/button/internal/carbon_button_border_modifier.dart';
import 'package:carbon_core/components/button/internal/carbon_button_control_state.dart';
import 'package:carbon_core/components/button/internal/carbon_button_foreground_modifier.dart';
import 'package:carbon_core/components/button/internal/carbon_button_padding_modifier.dart';
import 'package:carbon_core/components/button/internal/carbon_button_utils.dart';
import 'package:carbon_core/components/button/carbon_button.dart';
import 'package:carbon_global_raw_tokens/motion_raw_tokens.dart' as motion;
import 'package:carbon_theme_contract/carbon_theme.dart';

class CarbonButtonStyleModifier {
  static ButtonStyle buildButtonStyle(
    BuildContext context, {
    required CarbonButtonAppearance appearance,
    required CarbonButtonLayout layout,
    CarbonButtonControlState? buttonState,
    CarbonNavigationButtonLayout? navigationLayout,
    CarbonButtonComponent componentType = CarbonButtonComponent.defaultButton,
    CarbonButtonSize size = CarbonButtonSize.defaultSize,
  }) {
    final buttonTokens = CarbonTheme.of(context).componentsTokens(context).button;
    return ButtonStyle(
      backgroundColor: CarbonButtonBackgroundModifier.resolveBackgroundColor(
        context,
        appearance,
        buttonState,
      ),
      foregroundColor: CarbonButtonForegroundModifier.resolveForegroundColor(
        context,
        appearance,
        buttonState,
      ),
      splashFactory: NoSplash.splashFactory,
      overlayColor: WidgetStateProperty.all(
        ColorRawTokens.transparent,
      ),
      side: CarbonButtonBorderModifier.resolveBorderColor(
        context,
        appearance,
        buttonState,
      ),
      shape: WidgetStateProperty.all<RoundedRectangleBorder>(
        RoundedRectangleBorder(
          borderRadius: CarbonButtonBorderModifier.getBorderRadius(context),
        ),
      ),
      padding: WidgetStateProperty.all<EdgeInsetsGeometry>(
        CarbonButtonPaddingModifier.getPadding(
          context,
          layout,
          navigationLayout,
          componentType,
          size: size,
        ),
      ),
      minimumSize: WidgetStateProperty.all<Size>(
        Size(buttonTokens.sizeMinWidth(size), buttonTokens.sizeMinHeight(size)),
      ),
      tapTargetSize: MaterialTapTargetSize
          .shrinkWrap, // this added to eliminate the white space between container and outlined button in orange compact in focus state
      animationDuration: motion.durationFast01,
    );
  }
}
