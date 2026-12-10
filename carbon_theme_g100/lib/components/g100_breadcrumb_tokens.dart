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

// Carbon v11 Gray 100 theme tokens
import 'package:carbon_global_raw_tokens/dimension_raw_tokens.dart';
import 'package:carbon_theme_contract/carbon_tokens_provider.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_breadcrumb_tokens.dart';
import 'package:material_ui/material_ui.dart';

class G100BreadcrumbTokens extends CarbonBreadcrumbTokens {
  final CarbonProvidersTokens providersTokens;

  G100BreadcrumbTokens(this.providersTokens);

  @override
  Color get colorLink => providersTokens.colorScheme.linkPrimary;
  @override
  Color get colorLinkCurrent => providersTokens.colorScheme.textPrimary;
  @override
  Color get colorSlash => providersTokens.colorScheme.textPrimary;
  @override
  Color get colorBgHover => providersTokens.colorScheme.actionHover;
  @override
  Color get colorBgFocus => providersTokens.colorScheme.background;
  @override
  double get borderRadius => providersTokens.borderTokens.radiusDefault;
  @override
  double get spaceItemGap => DimensionRawTokens.spacing02;
}
