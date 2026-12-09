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
import 'package:carbon_theme_contract/carbon_tokens_provider.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_loading_tokens.dart';
import 'package:material_ui/material_ui.dart';

class G100LoadingTokens extends CarbonLoadingTokens {
  final CarbonProvidersTokens providersTokens;

  G100LoadingTokens(this.providersTokens);

  @override
  Color get colorSpinner => providersTokens.colorScheme.interactive;
  @override
  Color get colorTrack => providersTokens.colorScheme.borderSubtle01;
  @override
  Color get colorOverlay => providersTokens.colorScheme.overlay;
  @override
  double get sizeNormal => 88.0;
  @override
  double get sizeSmall => 16.0;
  @override
  double get strokeNormal => 8.0;
  @override
  double get strokeSmall => 2.0;
}
