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

import 'package:carbon_global_raw_tokens/motion_raw_tokens.dart' as motion;
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Style modifier for [CarbonCodeSnippet].
class CarbonCodeSnippetStyleModifier {
  static const double fontSize = 12.0;
  static const double lineHeight = 1.5;
  static final Duration feedbackDuration =
      motion.durationSlow02 +
      motion.durationSlow02 +
      motion.durationSlow02 -
      motion.durationFast02;

  static BoxDecoration getBoxDecoration(BuildContext context) {
    final tokens = CarbonTheme.of(context)
        .componentsTokens(context)
        .codeSnippet;
    return BoxDecoration(
      color: tokens.colorBg,
      border: Border.all(color: tokens.colorBorder),
      borderRadius: BorderRadius.circular(tokens.borderRadius),
    );
  }

  static TextStyle getCodeTextStyle(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).codeSnippet;
    return theme.typographyTokens
        .typeCodeMedium(context)
        .copyWith(
          fontSize: fontSize,
          height: lineHeight,
          color: tokens.colorText,
        );
  }
}
