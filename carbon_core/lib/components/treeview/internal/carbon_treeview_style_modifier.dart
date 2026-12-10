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

import 'package:carbon_core/components/treeview/carbon_treeview.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Style modifier for [CarbonTreeView].
class CarbonTreeViewStyleModifier {
  static double getRowHeight(BuildContext context, CarbonTreeViewSize size) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).treeView;
    return switch (size) {
      CarbonTreeViewSize.small => tokens.sizeRowSmall,
      CarbonTreeViewSize.medium => tokens.sizeRowMedium,
      CarbonTreeViewSize.large => tokens.sizeRowLarge,
    };
  }
}
