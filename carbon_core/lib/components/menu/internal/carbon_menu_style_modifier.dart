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

import 'package:carbon_core/components/menu/carbon_menu.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Style modifier for [CarbonMenu].
class CarbonMenuStyleModifier {
  static double getItemHeight(BuildContext context, CarbonMenuSize size) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).menu;
    return switch (size) {
      CarbonMenuSize.small => tokens.sizeItemHeightSmall,
      CarbonMenuSize.medium => tokens.sizeItemHeightMedium,
      CarbonMenuSize.large => tokens.sizeItemHeightLarge,
    };
  }

  static double getFontSize(CarbonMenuSize size) => switch (size) {
    CarbonMenuSize.small => 12.0,
    CarbonMenuSize.medium => 14.0,
    CarbonMenuSize.large => 16.0,
  };
}
