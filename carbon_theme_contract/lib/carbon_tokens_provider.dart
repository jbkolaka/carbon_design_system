/*
 * Software Name : Carbon Design System Flutter
 * SPDX-FileCopyrightText: Copyright (c) IBM Corp.
 * SPDX-License-Identifier: Apache-2.0
 *
 * This software is distributed under the Apache-2.0 license,
 * the text of which is available at https://www.apache.org/licenses/LICENSE-2.0
 * or see the "LICENSE" file for more details.
 *
 * Software description: Flutter library of reusable graphical components for Android and iOS
 */

import 'package:carbon_theme_contract/theme/scheme/color/carbon_color_scheme.dart';
import 'package:carbon_theme_contract/theme/scheme/responsive/carbon_space_scheme.dart';
import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_border_semantic_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_elevation_semantic_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_font_semantic_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_opacity_semantic_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_size_semantic_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_space_semantic_tokens.dart';

/// [CarbonProvidersTokens] is a container class that holds the theme-related tokens for color, border, and font.
/// It provides access to different theme tokens like [CarbonColorScheme], [CarbonBorderSemanticTokens], and [CarbonFontSemanticTokens] etc,
/// which are used to apply the appropriate styling across the application.
/// This class allows easy access to the semantic tokens for the theme, ensuring consistent design application.

class CarbonProvidersTokens {
  final CarbonColorScheme colorScheme;
  final CarbonOpacitySemanticTokens opacityTokens;
  final CarbonBorderSemanticTokens borderTokens;
  final CarbonElevationSemanticTokens elevationTokens;
  final CarbonSpaceSemanticTokens spaceTokens;
  final CarbonSpaceScheme spaceScheme;
  final CarbonSizeSemanticTokens sizeTokens;
  final CarbonFontSemanticTokens fontTokens;

  CarbonProvidersTokens({
    required this.colorScheme,
    required this.opacityTokens,
    required this.borderTokens,
    required this.elevationTokens,
    required this.spaceTokens,
    required this.spaceScheme,
    required this.sizeTokens,
    required this.fontTokens,
  });
}
