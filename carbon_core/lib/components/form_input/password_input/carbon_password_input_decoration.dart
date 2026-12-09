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

/// {@category Password input}
library;

import 'package:carbon_core/components/form_input/internal/carbon_form_input_decoration.dart';

/// Configuration for decorating the [CarbonPasswordInput] widget.
///
/// Provides properties to customize labels, hints, icons, helper and error texts,
/// loading states, and styling.
///
/// Parameters:
///
/// - [labelText]: The main label text displayed above or inside the input field.
///
/// - [helperText]: Additional information displayed below the input,
///   often used to guide or assist the user.
///
/// - [hintText]: A short placeholder or hint shown inside the input when empty,
///   describing the expected input.
///
/// - [prefixIcon]: A boolean indicating whether to display a lock icon at the start of the input field.
///   When true, displays a lock icon.
///
/// - [prefix]: A string displayed before the user's input, usually static text or units.
///
/// - [errorText]: Text shown below the input indicating an error state or invalid input.
///
/// - [loader]: An [CarbonTextInputLoader] instance to display a loading indicator inside the input.
///   Use [CarbonTextInputLoader] with optional [progress] value (0.0 to 1.0) for determinate loading,
///   or without progress for indeterminate loading. Use `null` to disable the loader.
///
/// - [constrainedMaxWidth]: When `true`, the item width is constrained to a maximum value defined by the design system.
///   When `false`, no specific width constraint is applied, allowing the component to size itself or follow external modifiers.
///   Defaults to `false`.
///

class CarbonPasswordInputDecoration {
  final String? labelText;
  final String? helperText;
  final String? hintText;
  final bool? prefixIcon;
  final String? prefix;
  final String? errorText;
  final CarbonTextInputLoader? loader;
  final bool? outlined;
  final bool constrainedMaxWidth;

  const CarbonPasswordInputDecoration({
    this.labelText,
    this.helperText,
    this.hintText,
    this.prefixIcon,
    this.prefix,
    this.errorText,
    this.loader,
    this.outlined = false,
    this.constrainedMaxWidth = false,
  });
}
