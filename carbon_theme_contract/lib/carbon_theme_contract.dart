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

import 'package:material_ui/material_ui.dart';
import 'package:carbon_theme_contract/carbon_tokens_provider.dart';
import 'package:carbon_theme_contract/theme/scheme/color/carbon_color_scheme.dart';
import 'package:carbon_theme_contract/theme/scheme/responsive/carbon_grid_scheme.dart';
import 'package:carbon_theme_contract/theme/scheme/responsive/carbon_size_scheme.dart';
import 'package:carbon_theme_contract/theme/scheme/responsive/carbon_space_scheme.dart';
import 'package:carbon_theme_contract/theme/scheme/typography/carbon_typography.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_components_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/material/carbon_material_color_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_border_semantic_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_color_semantic_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_elevation_semantic_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_font_semantic_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_grid_semantic_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_opacity_semantic_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_size_semantic_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_space_semantic_tokens.dart';

/// Contract to create an Carbon-compliant theme.
/// Any values that are not defined will inherit from the default Carbon White theme.

abstract interface class CarbonThemeContract {
  /// Theme display name.
  String get name;

  /// Material color matching used in the theme
  CarbonMaterialColorTokens get materialColorTokens;

  /// Color semantic tokens values used in the theme
  CarbonColorSemanticTokens get colorSemanticTokens;

  /// Returns design tokens specific to Carbon components for the active theme, using [BuildContext] to access the correct widget tree context.
  CarbonComponentsTokens componentsTokens(BuildContext context);

  /// Opacity semantic tokens values used in the theme
  CarbonOpacitySemanticTokens get opacityTokens;

  /// Border semantic tokens values used in the theme
  CarbonBorderSemanticTokens get borderTokens;

  /// Elevation semantic tokens values used in the theme
  CarbonElevationSemanticTokens get elevationTokens;

  /// Space semantic tokens values used in the theme
  CarbonSpaceSemanticTokens get spaceSemanticTokens;

  /// Size semantic tokens values used in the theme
  CarbonSizeSemanticTokens get sizeSemanticTokens;

  /// Grid semantic tokens values used in the theme
  CarbonGridSemanticTokens get gridSemanticTokens;

  /// Font semantic tokens values used in the theme
  CarbonFontSemanticTokens get fontTokens;

  /// Font family used in the theme
  /// You can provide your own theme font family `fontFamily: 'Oswald'`
  String? get fontFamily;

  /// Package name used in the theme: Ex : 'carbon_theme_white_label'.
  /// This refers to the package containing the theme resources
  /// ensuring that the font and other assets are correctly loaded from it
  String get packageName;

  /// Defines the configuration of the overall visual Theme for a MaterialApp or a widget subtree within the app, specifically for the light theme.
  /// This is used by [CarbonThemeTweakWidget] when forcing or switching to light mode.
  ThemeData get themeData;

  /// Defines the configuration of the overall visual Theme for a MaterialApp or a widget subtree within the app, specifically for the dark theme.
  /// This is used by [CarbonThemeTweakWidget] when forcing or switching to dark mode.
  ThemeData get darkThemeData;

  /// Returns the color scheme for the active theme, using [BuildContext] to access the correct widget tree context.
  CarbonColorScheme colorScheme(BuildContext context);

  /// Returns the space scheme for the active theme, using [BuildContext] to access the correct widget tree context.
  CarbonSpaceScheme spaceScheme(BuildContext context);

  /// Returns the size scheme for the active theme, using [BuildContext] to access the correct widget tree context.
  CarbonSizeScheme sizeScheme(BuildContext context);

  /// Returns the grid scheme for the active theme, using [BuildContext] to access the correct widget tree context.
  CarbonGridScheme gridScheme(BuildContext context);

  /// Returns the global design tokens (colors, borders, etc.) for the active theme, using [BuildContext] to access the correct widget tree context.
  CarbonProvidersTokens providersTokens(BuildContext context);

  /// Provides access to responsive typography styles based on the current theme and context.
  CarbonTypography get typographyTokens;
}
