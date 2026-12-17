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

import 'package:carbon_core/components/contained_list/carbon_contained_list.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Style modifier for [CarbonContainedList].
class CarbonContainedListStyleModifier {
  static double getItemHeight(
    BuildContext context,
    CarbonContainedListSize size, {
    required bool hasDescription,
  }) {
    final tokens = CarbonTheme.of(context)
        .componentsTokens(context)
        .containedList;
    if (hasDescription) {
      return switch (size) {
        CarbonContainedListSize.small => tokens.sizeItemLarge,
        CarbonContainedListSize.medium ||
        CarbonContainedListSize.large => tokens.sizeItemXLarge,
      };
    }
    return switch (size) {
      CarbonContainedListSize.small => tokens.sizeItemSmall,
      CarbonContainedListSize.medium => tokens.sizeItemMedium,
      CarbonContainedListSize.large => tokens.sizeItemLarge,
    };
  }

  static Color getBackgroundColor(
    BuildContext context,
    CarbonContainedListKind kind,
  ) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).containedList;
    return kind == CarbonContainedListKind.disclosed
        ? tokens.colorHeaderBg
        : tokens.colorBg;
  }
}
