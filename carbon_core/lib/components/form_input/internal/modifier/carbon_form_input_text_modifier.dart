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

/// A class that provides the tick color for the CarbonTextInput based on its state and error status.
class CarbonFormFieldsTextColorModifier {
  final BuildContext context;

  CarbonFormFieldsTextColorModifier(this.context);

  /// Gets the text Label color based on the control state and error status.
  Color getTextLabelColor(CarbonFormFieldsControlState state, bool error) {
    final colorsScheme = CarbonTheme.of(context).colorScheme;

    if (error) {
      switch (state) {
        case CarbonFormFieldsControlState.enabled:
          return colorsScheme(
            context,
          ).actionNegativeEnabled; // Color for enabled state with error
        case CarbonFormFieldsControlState.disabled:
          throw StateError(
            "Color not allowed for disabled state when error is true",
          ); // Handle disabled state
        case CarbonFormFieldsControlState.hovered:
          return colorsScheme(
            context,
          ).actionNegativeHover; // Color for hovered state with error
        case CarbonFormFieldsControlState.pressed:
          throw UnimplementedError();
        case CarbonFormFieldsControlState.focused:
          return colorsScheme(
            context,
          ).actionNegativePressed; // Color for focused state with error
        case CarbonFormFieldsControlState.readOnly:
          throw StateError(
            "Color not allowed for readOnly state when error is true",
          ); // Handle readOnly state
        case CarbonFormFieldsControlState.loading:
          throw StateError(
            "Color not allowed for Loading state when error is true",
          );
      }
    } else {
      switch (state) {
        case CarbonFormFieldsControlState.enabled:
          return colorsScheme(context).contentMuted; // Color for selected state
        case CarbonFormFieldsControlState.disabled:
          return colorsScheme(
            context,
          ).actionDisabled; // Color for disabled state
        case CarbonFormFieldsControlState.hovered:
          return colorsScheme(context).contentMuted; // Color for hovered state
        case CarbonFormFieldsControlState.pressed:
          return colorsScheme(
            context,
          ).contentDefault; // Color for pressed state
        case CarbonFormFieldsControlState.focused:
          return colorsScheme(context).contentMuted; // Color for focused state
        case CarbonFormFieldsControlState.readOnly:
          return colorsScheme(context).contentMuted; // Color for readOnly state
        case CarbonFormFieldsControlState.loading:
          return colorsScheme(context).contentMuted; // Color for selected state
      }
    }
  }

  /// Gets the text color based on the control state and error status.
  Color getTextColor(CarbonFormFieldsControlState state, bool error) {
    final colorsScheme = CarbonTheme.of(context).colorScheme;

    if (error) {
      return colorsScheme(context).contentDefault;
    } else {
      if (state == CarbonFormFieldsControlState.disabled) {
        return colorsScheme(context).actionDisabled; // Color for disabled state
      } else {
        return colorsScheme(context).contentDefault;
      }
    }
  }

  /// Gets the helper text color based on the control state status.
  Color getHelperTextColor(CarbonFormFieldsControlState state, bool error) {
    final colorsScheme = CarbonTheme.of(context).colorScheme;

    if (error) {
      switch (state) {
        case CarbonFormFieldsControlState.enabled:
          return colorsScheme(
            context,
          ).contentStatusNegative; // Color for enabled state with error
        case CarbonFormFieldsControlState.disabled:
          throw StateError(
            "Color not allowed for disabled state when error is true",
          ); // Handle disabled state
        case CarbonFormFieldsControlState.hovered:
          return colorsScheme(
            context,
          ).contentStatusNegative; // Color for hovered state with error
        case CarbonFormFieldsControlState.pressed:
          throw UnimplementedError();
        case CarbonFormFieldsControlState.focused:
          return colorsScheme(
            context,
          ).contentStatusNegative; // Color for focused state with error
        case CarbonFormFieldsControlState.readOnly:
          throw StateError(
            "Color not allowed for readOnly state when error is true",
          ); // Handle readOnly state
        case CarbonFormFieldsControlState.loading:
          throw UnimplementedError(
            "Error status for Loading state is not relevant",
          );
      }
    } else {
      switch (state) {
        case CarbonFormFieldsControlState.enabled:
          return colorsScheme(context).contentMuted; // Color for selected state
        case CarbonFormFieldsControlState.disabled:
          return colorsScheme(context).contentMuted; // Color for disabled state
        case CarbonFormFieldsControlState.hovered:
          return colorsScheme(context).contentMuted; // Color for hovered state
        case CarbonFormFieldsControlState.pressed:
          return colorsScheme(
            context,
          ).contentDefault; // Color for pressed state
        case CarbonFormFieldsControlState.focused:
          return colorsScheme(context).contentMuted; // Color for focused state
        case CarbonFormFieldsControlState.readOnly:
          return colorsScheme(context).contentMuted; // Color for readOnly state
        case CarbonFormFieldsControlState.loading:
          return colorsScheme(context).contentMuted; // Color for selected state
      }
    }
  }

  /// Gets the suffix/prefix text color based on the control state status.
  Color getSuffixPrefixTextColor(CarbonFormFieldsControlState state) {
    final colorsScheme = CarbonTheme.of(context).colorScheme;
    switch (state) {
      case CarbonFormFieldsControlState.enabled:
        return colorsScheme(context).contentMuted; // Color for selected state
      case CarbonFormFieldsControlState.disabled:
        return colorsScheme(context).actionDisabled; // Color for disabled state
      case CarbonFormFieldsControlState.hovered:
        return colorsScheme(context).contentMuted; // Color for hovered state
      case CarbonFormFieldsControlState.pressed:
        return colorsScheme(context).contentMuted; // Color for pressed state
      case CarbonFormFieldsControlState.focused:
        return colorsScheme(context).contentMuted; // Color for focused state
      case CarbonFormFieldsControlState.readOnly:
        return colorsScheme(context).contentMuted; // Color for readOnly state
      case CarbonFormFieldsControlState.loading:
        return colorsScheme(context).contentMuted; // Color for selected state
    }
  }

  /// Gets the hint text color (placeholder) based on the control state status.
  Color getHintTextColor(CarbonFormFieldsControlState state) {
    final theme = CarbonTheme.of(context);

    switch (state) {
      case CarbonFormFieldsControlState.enabled:
        return theme.colorScheme(context).contentMuted;
      case CarbonFormFieldsControlState.disabled:
        return theme.colorScheme(context).actionDisabled;
      case CarbonFormFieldsControlState.hovered:
        return theme.colorScheme(context).contentMuted;
      case CarbonFormFieldsControlState.pressed:
        // TODO: Handle this case.
        throw UnimplementedError();
      case CarbonFormFieldsControlState.focused:
        return theme.colorScheme(context).contentMuted;
      case CarbonFormFieldsControlState.readOnly:
        return theme.colorScheme(context).contentMuted;
      case CarbonFormFieldsControlState.loading:
        return theme.colorScheme(context).contentMuted;
    }
  }

  /// Gets the cursor text color based on the control state status.
  Color getCursorTextColor(CarbonFormFieldsControlState state, bool error) {
    final colorsScheme = CarbonTheme.of(context).colorScheme;

    if (error) {
      switch (state) {
        case CarbonFormFieldsControlState.enabled:
          return colorsScheme(
            context,
          ).actionNegativePressed; // Color for focused state with error
        case CarbonFormFieldsControlState.disabled:
          return colorsScheme(
            context,
          ).actionNegativePressed; // Color for focused state with error
        case CarbonFormFieldsControlState.hovered:
          return colorsScheme(
            context,
          ).actionNegativePressed; // Color for focused state with error
        case CarbonFormFieldsControlState.pressed:
          throw UnimplementedError();
        case CarbonFormFieldsControlState.focused:
          return colorsScheme(
            context,
          ).actionNegativePressed; // Color for focused state with error
        case CarbonFormFieldsControlState.readOnly:
          return colorsScheme(
            context,
          ).actionNegativePressed; // Color for focused state with error
        case CarbonFormFieldsControlState.loading:
          throw UnimplementedError(
            "Error status for Loading state is not relevant",
          );
      }
    } else {
      switch (state) {
        case CarbonFormFieldsControlState.enabled:
          return colorsScheme(
            context,
          ).contentDefault; // Color for focused state
        case CarbonFormFieldsControlState.disabled:
          return colorsScheme(
            context,
          ).contentDefault; // Color for focused state
        case CarbonFormFieldsControlState.hovered:
          return colorsScheme(
            context,
          ).contentDefault; // Color for focused state
        case CarbonFormFieldsControlState.pressed:
          return colorsScheme(
            context,
          ).contentDefault; // Color for focused state
        case CarbonFormFieldsControlState.focused:
          return colorsScheme(
            context,
          ).contentDefault; // Color for focused state
        case CarbonFormFieldsControlState.readOnly:
          return colorsScheme(
            context,
          ).contentDefault; // Color for focused state
        case CarbonFormFieldsControlState.loading:
          return colorsScheme(
            context,
          ).contentDefault; // Color for focused state
      }
    }
  }
}
