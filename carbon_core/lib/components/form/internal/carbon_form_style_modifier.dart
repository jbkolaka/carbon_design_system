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

import 'package:carbon_core/components/form/carbon_form.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Style modifier for [CarbonForm].
class CarbonFormStyleModifier {
  static EdgeInsets getPadding(BuildContext context, CarbonFormType type) {
    final space = CarbonTheme.of(context).spaceScheme(context);
    return switch (type) {
      CarbonFormType.group => EdgeInsets.only(
        top: space.fixedMedium,
        left: space.fixedMedium,
        right: space.fixedMedium,
        bottom: space.fixedLarge,
      ),
      CarbonFormType.blank => EdgeInsets.only(bottom: space.fixedLarge),
    };
  }

  static Color getBackgroundColor(BuildContext context, CarbonFormType type) {
    final colors = CarbonTheme.of(context).colorScheme(context);
    return switch (type) {
      CarbonFormType.blank => colors.background,
      CarbonFormType.group => colors.layer01,
    };
  }
}
