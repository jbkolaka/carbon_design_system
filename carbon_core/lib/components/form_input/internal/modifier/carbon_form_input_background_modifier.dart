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
import 'package:carbon_theme_contract/carbon_theme.dart';

/// Used to apply the right background color associated to the state
class CarbonFormFieldsBackgroundColorModifier {
  final BuildContext context;

  CarbonFormFieldsBackgroundColorModifier(this.context);

  Color? getBackgroundColor(
    CarbonFormFieldsControlState state, [
    bool isError = false,
    bool? outlined,
  ]) {
    final theme = CarbonTheme.of(context);
    final error = isError == true;
    final defaultStyle = outlined == false;

    if (error) {
      // Error
      switch (state) {
        case CarbonFormFieldsControlState.enabled:
          return defaultStyle
              ? theme.colorScheme(context).surfaceStatusNegativeMuted
              : null;
        case CarbonFormFieldsControlState.disabled:
          throw UnimplementedError(
            "Error status for Disabled state is not relevant",
          );
        case CarbonFormFieldsControlState.hovered:
          return theme.colorScheme(context).surfaceStatusNegativeMuted;
        case CarbonFormFieldsControlState.pressed:
          // TODO: Handle this case.
          throw UnimplementedError();
        case CarbonFormFieldsControlState.focused:
          return defaultStyle
              ? theme.colorScheme(context).surfaceStatusNegativeMuted
              : null;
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
          return defaultStyle
              ? theme.colorScheme(context).actionSupportEnabled
              : null;
        case CarbonFormFieldsControlState.disabled:
          return theme.colorScheme(context).actionSupportDisabled;
        case CarbonFormFieldsControlState.hovered:
          return theme.colorScheme(context).actionSupportHover;
        case CarbonFormFieldsControlState.pressed:
          return theme.colorScheme(context).actionSupportPressed;
        case CarbonFormFieldsControlState.focused:
          return defaultStyle
              ? theme.colorScheme(context).actionSupportPressed
              : null;
        case CarbonFormFieldsControlState.readOnly:
          return defaultStyle
              ? null
              : theme.colorScheme(context).actionSupportDisabled;
        case CarbonFormFieldsControlState.loading:
          return theme.colorScheme(context).actionSupportLoading;
      }
    }
  }
}
