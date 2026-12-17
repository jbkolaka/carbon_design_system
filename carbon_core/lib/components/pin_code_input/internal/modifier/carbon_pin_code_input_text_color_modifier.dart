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

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

/// A class that provides the tick color for the CarbonPinCodeInput based on its state and error status.
class CarbonPinCodeInputTextColorModifier {
  final BuildContext context;

  CarbonPinCodeInputTextColorModifier(this.context);

  /// Gets the cursor text color based on the control error status.
  Color getPinCodeCursorColor(bool error) {
    final colorsScheme = CarbonTheme.of(context).colorScheme(context);
    if (error) {
      return colorsScheme.actionNegativePressed;
    } else {
      return colorsScheme.contentDefault;
    }
  }

  /// Gets the helper text for pin code input color based on the error state
  Color getPinCodeHelperTextColor(bool error) {
    final colorsScheme = CarbonTheme.of(context).colorScheme(context);
    if (error) {
      return colorsScheme.contentStatusNegative;
    } else {
      return colorsScheme.contentMuted;
    }
  }
}
