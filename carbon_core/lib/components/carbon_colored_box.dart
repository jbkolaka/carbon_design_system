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
import 'package:carbon_core/components/button/carbon_button.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

///
/// An Carbon colored box is a [Box] where content color is automatically adjusted to maximize the contrast with the chosen background [color].
///
/// Moreover, the colors of several Carbon components are also automatically adjusted.
/// Some tokens associated with these specific colors can be customized and are identified with the `Mono` suffix (for instance [CarbonButtonTokens.colorBgDefaultEnabledMono]).
///
/// [color] The background color of the colored box.
/// [child] content The content of this colored box.
///
///
/// ## Yo can use [CarbonColoredBox] with [CarbonButton] like this
///
///
/// ```dart
/// CarbonColoredBox(
///       color: CarbonColoredBoxColor.brandPrimary
///       child: CarbonButton(
///         label: "Label",
///         onPressed: () {}
///       ),
///     );
/// ```
///
///
class CarbonColoredBox extends StatelessWidget {
  final Widget child;
  final CarbonColoredBoxColor? color;

  const CarbonColoredBox({required this.child, this.color, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: color?.getValue(context),
      child: Padding(
        padding: EdgeInsetsDirectional.symmetric(
          vertical: CarbonTheme.of(context).spaceScheme(context).fixedMedium,
          horizontal: CarbonTheme.of(context).gridScheme(context).margin,
        ),
        child: Center(child: child),
      ),
    );
  }
}

///Represents the possible background colors of an [CarbonColoredBox].
enum CarbonColoredBoxColor {
  brandPrimary,
  statusAccentEmphasized,
  statusAccentMuted,
  statusInfoEmphasized,
  statusInfoMuted,
  statusNegativeEmphasized,
  statusNegativeMuted,
  statusNeutralEmphasized,
  statusNeutralMuted,
  statusPositiveEmphasized,
  statusPositiveMuted,
  statusWarningEmphasized,
  statusWarningMuted;

  Color getValue(BuildContext context) {
    final theme = CarbonTheme.of(context);

    switch (this) {
      case CarbonColoredBoxColor.brandPrimary:
        return theme.colorScheme(context).surfaceBrandPrimary;
      case CarbonColoredBoxColor.statusAccentEmphasized:
        return theme.colorScheme(context).surfaceStatusAccentEmphasized;
      case CarbonColoredBoxColor.statusAccentMuted:
        return theme.colorScheme(context).surfaceStatusAccentMuted;
      case CarbonColoredBoxColor.statusInfoEmphasized:
        return theme.colorScheme(context).surfaceStatusInfoEmphasized;
      case CarbonColoredBoxColor.statusInfoMuted:
        return theme.colorScheme(context).surfaceStatusInfoMuted;
      case CarbonColoredBoxColor.statusNegativeEmphasized:
        return theme.colorScheme(context).surfaceStatusNegativeEmphasized;
      case CarbonColoredBoxColor.statusNegativeMuted:
        return theme.colorScheme(context).surfaceStatusNegativeMuted;
      case CarbonColoredBoxColor.statusNeutralEmphasized:
        return theme.colorScheme(context).repositoryNeutralEmphasizedHigh;
      case CarbonColoredBoxColor.statusNeutralMuted:
        return theme.colorScheme(context).surfaceSecondary;
      case CarbonColoredBoxColor.statusPositiveEmphasized:
        return theme.colorScheme(context).surfaceStatusPositiveEmphasized;
      case CarbonColoredBoxColor.statusPositiveMuted:
        return theme.colorScheme(context).surfaceStatusPositiveMuted;
      case CarbonColoredBoxColor.statusWarningEmphasized:
        return theme.colorScheme(context).surfaceStatusWarningEmphasized;
      case CarbonColoredBoxColor.statusWarningMuted:
        return theme.colorScheme(context).surfaceStatusWarningMuted;
    }
  }
}
