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

import 'package:carbon_core/components/content_switcher/carbon_content_switcher.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Style modifier for [CarbonContentSwitcher].
class CarbonContentSwitcherStyleModifier {
  static double getHeight(
    BuildContext context,
    CarbonContentSwitcherSize size,
  ) {
    final tokens = CarbonTheme.of(context)
        .componentsTokens(context)
        .contentSwitcher;
    return switch (size) {
      CarbonContentSwitcherSize.small => tokens.sizeHeightSmall,
      CarbonContentSwitcherSize.medium => tokens.sizeHeightMedium,
      CarbonContentSwitcherSize.large => tokens.sizeHeightLarge,
    };
  }

  static Color getForegroundColor(
    BuildContext context, {
    required bool enabled,
    required bool selected,
  }) {
    final tokens = CarbonTheme.of(context)
        .componentsTokens(context)
        .contentSwitcher;
    if (!enabled) return tokens.colorDisabledText;
    return selected ? tokens.colorSelectedText : tokens.colorText;
  }
}
