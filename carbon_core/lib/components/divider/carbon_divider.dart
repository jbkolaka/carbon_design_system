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

/// {@category Divider}
library;

import 'package:material_ui/material_ui.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

/// [Carbon Divider design guidelines](https://r.orange.fr/r/S-carbon-doc-divider)
///
/// **Reference design version : 1.0.0**
///
/// Divider is a UI element that allows to structure the content by visually separating the content zones. Divider improves readability
/// and content organization without introducing a stronger visual hierarchy like a heading or a container would.
///
/// You can choose the orientation by using one of the named constructors:
/// - [CarbonDivider.horizontal]
/// - [CarbonDivider.vertical]
///
/// The following parameters are available:
/// - [color] The color of the divider, chosen from the [CarbonDividerColor] enum.
///   Default value set to [CarbonDividerColor.defaultColor].
/// - [length] The length of the divider (width for horizontal, height for vertical).
///   Defaults to [double.infinity] for horizontal and 0 for vertical.
/// - [thickness] The thickness of the divider (height for horizontal, width for vertical).
/// - [margin] Optional margin around the divider, for spacing from surrounding content.
///
///
/// ### You can use [CarbonDivider] component in your project, customizing parameters as needed :
///
/// **Divider horizontal with default color :**
///
/// Separates stacked vertical sections. Example use case: Between main content and a footer.
///
///
/// ```dart
///CarbonDivider.horizontal(
///       color: CarbonDividerColor.defaultColor
///       )
/// ```
///
///
/// **Divider vertical with default color :**
///
/// Separates horizontally aligned elements. Example use case: Between two columns in a layout.
///
/// ```dart
///CarbonDivider.vertical(
///       color: CarbonDividerColor.defaultColor
///       )
/// ```
///

class CarbonDivider extends StatelessWidget {
  final Axis orientation;
  final CarbonDividerColor color;
  final double length;
  final double? thickness;
  final EdgeInsetsGeometry? margin;

  /// Creates an horizontal divider.
  const CarbonDivider.horizontal({
    super.key,
    this.color = CarbonDividerColor.defaultColor,
    this.length = double.infinity,
    this.thickness,
    this.margin,
  }) : orientation = Axis.horizontal;

  /// Creates a vertical divider.
  const CarbonDivider.vertical({
    super.key,
    this.color = CarbonDividerColor.defaultColor,
    this.length = 0,
    this.thickness,
    this.margin,
  }) : orientation = Axis.vertical;

  @override
  Widget build(BuildContext context) {
    final actualThickness =
        thickness ??
        CarbonTheme.of(context).componentsTokens(context).divider.borderWidth;

    final divider = Container(
      color: color.getColor(context),
      width: orientation == Axis.horizontal ? length : actualThickness,
      height: orientation == Axis.horizontal ? actualThickness : 50,
      margin: margin,
    );

    return Padding(
      padding: EdgeInsetsDirectional.all(
        CarbonTheme.of(context).spaceScheme(context).fixedNone,
      ),
      child: divider,
    );
  }
}

/// Represents the available colors for [CarbonDivider].
///
/// The authorized colors are :
///
/// - color-border-default,
/// - color-border-muted,
/// - color-border-emphasized,
/// - color-border-brand-primary (secondary/tertiary),
/// - color-border-on-brand-primary (secondary/tertiary),
/// - color-always-black,
/// - color-always-white,
/// - color-always-on-black,
/// - color-always-on-white
///
///
enum CarbonDividerColor {
  defaultColor,
  muted,
  emphasized,
  brandPrimary,
  onBrandPrimary,
  alwaysBlack,
  alwaysOnBlack,
  alwaysWhite,
  alwaysOnWhite;

  Color getColor(BuildContext context) {
    final theme = CarbonTheme.of(context);

    switch (this) {
      case CarbonDividerColor.muted:
        return theme.colorScheme(context).borderMuted;
      case CarbonDividerColor.emphasized:
        return theme.colorScheme(context).borderEmphasized;
      case CarbonDividerColor.brandPrimary:
        return theme.colorScheme(context).borderBrandPrimary;
      case CarbonDividerColor.onBrandPrimary:
        return theme.colorScheme(context).borderOnBrandPrimary;
      case CarbonDividerColor.alwaysBlack:
        return theme.colorScheme(context).alwaysBlack;
      case CarbonDividerColor.alwaysOnBlack:
        return theme.colorScheme(context).alwaysOnBlack;
      case CarbonDividerColor.alwaysWhite:
        return theme.colorScheme(context).alwaysWhite;
      case CarbonDividerColor.alwaysOnWhite:
        return theme.colorScheme(context).alwaysOnWhite;
      default:
        return theme.colorScheme(context).borderDefault;
    }
  }
}
