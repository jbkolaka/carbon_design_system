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

import 'package:carbon_core/components/pagination/carbon_pagination.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Style modifier for [CarbonPagination].
class CarbonPaginationStyleModifier {
  static double getControlHeight(
    BuildContext context,
    CarbonPaginationSize size,
  ) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).pagination;
    return switch (size) {
      CarbonPaginationSize.small => tokens.sizeHeightSmall,
      CarbonPaginationSize.medium => tokens.sizeHeightMedium,
      CarbonPaginationSize.large ||
      CarbonPaginationSize.xl => tokens.sizeHeightLarge,
    };
  }
}
