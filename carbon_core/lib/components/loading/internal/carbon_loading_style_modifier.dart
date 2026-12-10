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
import 'package:carbon_global_raw_tokens/color_raw_tokens.dart';
import 'package:carbon_global_raw_tokens/motion_raw_tokens.dart' as motion;
import 'package:material_ui/material_ui.dart';

/// Style modifier for [CarbonLoading].
class CarbonLoadingStyleModifier {
  static final Duration animationDuration = motion.durationSlow02;

  static double getSize(BuildContext context, {required bool small}) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).loading;
    return small ? tokens.sizeSmall : tokens.sizeNormal;
  }

  static double getStrokeWidth(BuildContext context, {required bool small}) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).loading;
    return small ? tokens.strokeSmall : tokens.strokeNormal;
  }

  static Color getSpinnerColor(BuildContext context) {
    return CarbonTheme.of(context)
        .componentsTokens(context)
        .loading
        .colorSpinner;
  }

  static Color getTrackColor(BuildContext context, {required bool small}) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).loading;
    return small
        ? tokens.colorTrack
        : ColorRawTokens.transparent;
  }

  static Color getOverlayColor(BuildContext context) {
    return CarbonTheme.of(context)
        .componentsTokens(context)
        .loading
        .colorOverlay;
  }
}
