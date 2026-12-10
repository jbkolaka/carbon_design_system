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

/// {@category Alert}
/// {@category Button}
/// {@category Checkbox}
/// {@category Chip}
/// {@category Link}
/// {@category Radio button}
/// {@category Switch}
/// {@category Text input}
library;

import 'package:material_ui/material_ui.dart';
import 'package:carbon_core/components/chip/carbon_filter_chip.dart';

/// Configuration for icon in a some component like [CarbonLink], [CarbonButton] and [CarbonFilterChip].
///
/// Provides properties to customize the icon and its tinting behavior.
///
/// Parameters:
/// - [assetsName]: The name or path of the SVG asset to display.
/// - [tinted]: When `true` (default), the icon is colored with the theme's foreground color.
///   When `false`, the icon displays with its original colors (useful for multi-color icons).
///   Note: Untinted icons must ensure sufficient contrast with the background for accessibility.
class CarbonIcon {
  /// The path to the custom SVG asset for the icon.
  final String assetsName;

  ///  Controls whether the icon should be tinted with the theme color. Defaults to `true`.
  ///  When set to `false`, the icon is displayed with its original colors (e.g., for multi-color icons).
  ///   Note that untinted icons must ensure sufficient contrast with the background for accessibility reasons.
  final bool tinted;

  /// The background color to apply behind the icon.
  ///
  /// Only applicable when [tinted] is `false`. When [tinted] is `true`,
  /// this parameter is ignored and the theme's default background color is used instead.
  final Color? backgroundColor;

  /// Description of the chip's content for accessibility purposes. This value is ignored if the component also contains a label.
  final String? semanticsLabel;

  const CarbonIcon(
    this.assetsName, {
    this.tinted = true,
    this.backgroundColor,
    this.semanticsLabel,
  });
}
