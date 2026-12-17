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

import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Style modifier for [CarbonTile].
class CarbonTileStyleModifier {
  static Color getBackgroundColor(
    BuildContext context, {
    required bool enabled,
  }) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).tile;
    return enabled ? tokens.colorBg : tokens.colorBgDisabled;
  }

  static Color getLabelColor(BuildContext context, {required bool enabled}) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).tile;
    return enabled ? tokens.colorLabel : tokens.colorTextDisabled;
  }

  static Color getTitleColor(BuildContext context, {required bool enabled}) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).tile;
    return enabled ? tokens.colorTitle : tokens.colorTextDisabled;
  }

  static Color getDescriptionColor(
    BuildContext context, {
    required bool enabled,
  }) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).tile;
    return enabled ? tokens.colorDescription : tokens.colorTextDisabled;
  }
}
