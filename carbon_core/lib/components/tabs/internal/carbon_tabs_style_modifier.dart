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

import 'package:carbon_core/components/tabs/carbon_tabs.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Style modifier for [CarbonTabs].
class CarbonTabsStyleModifier {
  static double getTabHeight(BuildContext context, CarbonTabsSize size) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).tabs;
    return switch (size) {
      CarbonTabsSize.small => tokens.sizeHeightSmall,
      CarbonTabsSize.medium => tokens.sizeHeightMedium,
      CarbonTabsSize.large => tokens.sizeHeightLarge,
    };
  }

  static Color getTabTextColor(
    BuildContext context, {
    required bool disabled,
    required bool selected,
  }) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).tabs;
    if (disabled) return tokens.colorTextDisabled;
    return selected ? tokens.colorTextSelected : tokens.colorText;
  }
}
