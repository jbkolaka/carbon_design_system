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
import 'package:carbon_core/components/form_input/internal/carbon_form_input_control_state.dart';
import 'package:carbon_theme_contract/config/carbon_theme_config_model.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

/// A class that provides the border color for the CarbonTextInput based on its state and selection
class CarbonFormFieldsBorderModifier {
  final BuildContext context;

  CarbonFormFieldsBorderModifier(this.context);

  /// Gets the borderSide based on the text input state and whether it is selected
  Border getBorder(
    CarbonFormFieldsControlState state, [
    bool isError = false,
    bool? outlined,
  ]) {
    final textInput = CarbonTheme.of(context)
        .componentsTokens(context)
        .textInput;
    final theme = CarbonTheme.of(context);
    final defaultStyle = outlined == false;

    if (isError) {
      switch (state) {
        case CarbonFormFieldsControlState.enabled:
          return Border(
            bottom: BorderSide(
              color: theme.colorScheme(context).actionNegativeEnabled,
              width: textInput.borderWidthDefault,
            ),
            top: defaultStyle
                ? BorderSide.none
                : BorderSide(
                    color: theme.colorScheme(context).actionNegativeEnabled,
                    width: textInput.borderWidthDefault,
                  ),
            left: defaultStyle
                ? BorderSide.none
                : BorderSide(
                    color: theme.colorScheme(context).actionNegativeEnabled,
                    width: textInput.borderWidthDefault,
                  ),
            right: defaultStyle
                ? BorderSide.none
                : BorderSide(
                    color: theme.colorScheme(context).actionNegativeEnabled,
                    width: textInput.borderWidthDefault,
                  ),
          );
        case CarbonFormFieldsControlState.disabled:
          throw UnimplementedError(
            "Error status for Disabled state is not relevant",
          );
        case CarbonFormFieldsControlState.hovered:
          return Border(
            bottom: BorderSide(
              color: theme.colorScheme(context).actionNegativeHover,
              width: textInput.borderWidthDefault,
            ),
            top: defaultStyle
                ? BorderSide.none
                : BorderSide(
                    color: theme.colorScheme(context).actionNegativeHover,
                    width: textInput.borderWidthDefault,
                  ),
            left: defaultStyle
                ? BorderSide.none
                : BorderSide(
                    color: theme.colorScheme(context).actionNegativeHover,
                    width: textInput.borderWidthDefault,
                  ),
            right: defaultStyle
                ? BorderSide.none
                : BorderSide(
                    color: theme.colorScheme(context).actionNegativeHover,
                    width: textInput.borderWidthDefault,
                  ),
          );
        case CarbonFormFieldsControlState.pressed:
          // TODO: Handle this case.
          throw UnimplementedError();
        case CarbonFormFieldsControlState.focused:
          return Border(
            bottom: BorderSide(
              color: theme.colorScheme(context).actionNegativePressed,
              width: textInput.borderWidthFocus,
            ),
            top: defaultStyle
                ? BorderSide.none
                : BorderSide(
                    color: theme.colorScheme(context).actionNegativePressed,
                    width: textInput.borderWidthFocus,
                  ),
            left: defaultStyle
                ? BorderSide.none
                : BorderSide(
                    color: theme.colorScheme(context).actionNegativePressed,
                    width: textInput.borderWidthFocus,
                  ),
            right: defaultStyle
                ? BorderSide.none
                : BorderSide(
                    color: theme.colorScheme(context).actionNegativePressed,
                    width: textInput.borderWidthFocus,
                  ),
          );
        case CarbonFormFieldsControlState.readOnly:
          throw UnimplementedError(
            "Error status for Read only state is not relevant",
          );
        case CarbonFormFieldsControlState.loading:
          throw UnimplementedError(
            "Error status for Loading state is not relevant",
          );
      }
    } else {
      switch (state) {
        case CarbonFormFieldsControlState.enabled:
          return Border(
            bottom: getBorderSideByState(state),
            top: defaultStyle ? BorderSide.none : getBorderSideByState(state),
            left: defaultStyle ? BorderSide.none : getBorderSideByState(state),
            right: defaultStyle ? BorderSide.none : getBorderSideByState(state),
          );
        case CarbonFormFieldsControlState.disabled:
          return Border(
            bottom: getBorderSideByState(state),
            top: defaultStyle ? BorderSide.none : getBorderSideByState(state),
            left: defaultStyle ? BorderSide.none : getBorderSideByState(state),
            right: defaultStyle ? BorderSide.none : getBorderSideByState(state),
          );
        case CarbonFormFieldsControlState.hovered:
          return Border(
            bottom: getBorderSideByState(state),
            top: defaultStyle ? BorderSide.none : getBorderSideByState(state),
            left: defaultStyle ? BorderSide.none : getBorderSideByState(state),
            right: defaultStyle ? BorderSide.none : getBorderSideByState(state),
          );
        case CarbonFormFieldsControlState.pressed:
          // TODO: Handle this case.
          throw UnimplementedError();
        case CarbonFormFieldsControlState.focused:
          return Border(
            bottom: getBorderSideByState(state),
            top: defaultStyle ? BorderSide.none : getBorderSideByState(state),
            left: defaultStyle ? BorderSide.none : getBorderSideByState(state),
            right: defaultStyle ? BorderSide.none : getBorderSideByState(state),
          );
        case CarbonFormFieldsControlState.readOnly:
          return Border(
            bottom: defaultStyle
                ? getBorderSideByState(state)
                : BorderSide.none,
            top: defaultStyle ? getBorderSideByState(state) : BorderSide.none,
            left: defaultStyle ? getBorderSideByState(state) : BorderSide.none,
            right: defaultStyle ? getBorderSideByState(state) : BorderSide.none,
          );
        case CarbonFormFieldsControlState.loading:
          return Border(
            bottom: getBorderSideByState(state),
            top: defaultStyle ? BorderSide.none : getBorderSideByState(state),
            left: defaultStyle ? BorderSide.none : getBorderSideByState(state),
            right: defaultStyle ? BorderSide.none : getBorderSideByState(state),
          );
      }
    }
  }

  /// Returns a [BorderSide] based on the given [CarbonTextInputControlState].
  ///
  /// Uses [CarbonTheme] to pick the border color and width for each state:
  /// - enabled → `colorBorderEnabled`, `borderWidthDefault`
  /// - disabled → `actionDisabled`, `borderWidthDefault`
  /// - hovered → `colorBorderHover`, `borderWidthDefault`
  /// - pressed → not implemented (throws [UnimplementedError])
  /// - focused → `colorBorderFocus`, `borderWidthFocus`
  /// - readOnly → `borderMuted`, `borderWidthDefault`
  /// - loading → `colorBorderLoading`, `borderWidthDefault`
  BorderSide getBorderSideByState(CarbonFormFieldsControlState state) {
    final textInput = CarbonTheme.of(context)
        .componentsTokens(context)
        .textInput;
    final theme = CarbonTheme.of(context);

    switch (state) {
      case CarbonFormFieldsControlState.enabled:
        return BorderSide(
          color: textInput.colorBorderEnabled,
          width: textInput.borderWidthDefault,
        );
      case CarbonFormFieldsControlState.disabled:
        return BorderSide(
          color: theme.colorScheme(context).actionDisabled,
          width: textInput.borderWidthDefault,
        );
      case CarbonFormFieldsControlState.hovered:
        return BorderSide(
          color: textInput.colorBorderHover,
          width: textInput.borderWidthDefault,
        );
      case CarbonFormFieldsControlState.pressed:
        // TODO: Handle this case.
        throw UnimplementedError();
      case CarbonFormFieldsControlState.focused:
        return BorderSide(
          color: textInput.colorBorderFocus,
          width: textInput.borderWidthFocus,
        );
      case CarbonFormFieldsControlState.readOnly:
        return BorderSide(
          color: theme.colorScheme(context).borderMuted,
          width: textInput.borderWidthDefault,
        );
      case CarbonFormFieldsControlState.loading:
        return BorderSide(
          color: textInput.colorBorderLoading,
          width: textInput.borderWidthDefault,
        );
    }
  }

  /// Static method to get the border radius for a text input based on the border parameter.
  /// Returns a [BorderRadius] object with the appropriate radius value.
  BorderRadius getBorderRadius(BuildContext context) {
    final textInput = CarbonTheme.of(context)
        .componentsTokens(context)
        .textInput;
    // Check if rounded borders are enabled in the theme config
    final rounded =
        CarbonThemeConfigModel.of(context)?.textInput?.rounded ?? false;

    switch (rounded) {
      case true:
        return BorderRadius.circular(textInput.borderRadiusRounded);
      case false:
        return BorderRadius.circular(textInput.borderRadiusDefault);
    }
  }
}
