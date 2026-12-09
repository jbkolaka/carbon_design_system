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

import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_color_action_semantic_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_color_ai_semantic_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_color_always_semantic_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_color_bg_semantic_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_color_border_semantic_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_color_content_semantic_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_color_opacity_semantic_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_color_overlay_semantic_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_color_repository_semantic_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_color_surface_semantic_tokens.dart';

class CarbonColorSemanticTokens {
  final CarbonColorActionSemanticTokens actionColorTokens;
  final CarbonColorAiSemanticTokens aiColorTokens;
  final CarbonColorAlwaysSemanticTokens alwaysColorTokens;
  final CarbonColorBgSemanticTokens backgroundColorTokens;
  final CarbonColorBorderSemanticTokens borderColorTokens;
  final CarbonColorContentSemanticTokens contentColorTokens;
  final CarbonColorOpacitySemanticTokens opacityColorTokens;
  final CarbonColorOverlaySemanticTokens overlayColorTokens;
  final CarbonColorSurfaceSemanticTokens surfaceColorTokens;
  final CarbonColorRepositorySemanticTokens repositoryColorTokens;

  const CarbonColorSemanticTokens({
    required this.actionColorTokens,
    required this.aiColorTokens,
    required this.alwaysColorTokens,
    required this.backgroundColorTokens,
    required this.borderColorTokens,
    required this.contentColorTokens,
    required this.opacityColorTokens,
    required this.overlayColorTokens,
    required this.surfaceColorTokens,
    required this.repositoryColorTokens,
  });
}
