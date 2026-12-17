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

/// Used to apply the right foreground color associated to the state
class CarbonFormFieldsForegroundColorModifier {
  final BuildContext context;

  CarbonFormFieldsForegroundColorModifier(this.context);

  Color getForegroundColor(CarbonFormFieldsControlState state) {
    final theme = CarbonTheme.of(context);

    switch (state) {
      case CarbonFormFieldsControlState.enabled:
        return theme.colorScheme(context).actionNegativeEnabled;
      case CarbonFormFieldsControlState.disabled:
        throw UnimplementedError(
          "Error status for Disabled state is not relevant",
        );
      case CarbonFormFieldsControlState.hovered:
        return theme.colorScheme(context).actionNegativeHover;
      case CarbonFormFieldsControlState.pressed:
        throw UnimplementedError();
      case CarbonFormFieldsControlState.focused:
        return theme.colorScheme(context).actionNegativePressed;
      case CarbonFormFieldsControlState.readOnly:
        throw UnimplementedError(
          "Error status for Read only state is not relevant",
        );
      case CarbonFormFieldsControlState.loading:
        throw UnimplementedError(
          "Error status for Loading state is not relevant",
        );
    }
  }

  Color getIconColor(CarbonFormFieldsControlState state) {
    final theme = CarbonTheme.of(context);

    switch (state) {
      case CarbonFormFieldsControlState.enabled:
        return theme.colorScheme(context).contentMuted;
      case CarbonFormFieldsControlState.disabled:
        return theme.colorScheme(context).actionDisabled;
      case CarbonFormFieldsControlState.hovered:
        return theme.colorScheme(context).contentMuted;
      case CarbonFormFieldsControlState.pressed:
        throw UnimplementedError();
      case CarbonFormFieldsControlState.focused:
        return theme.colorScheme(context).contentMuted;
      case CarbonFormFieldsControlState.readOnly:
        return theme.colorScheme(context).contentMuted;
      case CarbonFormFieldsControlState.loading:
        return theme.colorScheme(context).contentMuted;
    }
  }
}
