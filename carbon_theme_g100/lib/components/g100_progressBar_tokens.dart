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
import 'package:carbon_theme_contract/theme/tokens/components/carbon_progressBar_tokens.dart';
import 'package:material_ui/material_ui.dart';

class G100ProgressBarTokens extends CarbonProgressBarTokens {
  final CarbonProvidersTokens providersTokens;

  G100ProgressBarTokens(this.providersTokens);

  @override
  Color get colorTrack => providersTokens.colorScheme.layer02;
  @override
  Color get colorBarActive => providersTokens.colorScheme.interactive;
  @override
  Color get colorBarFinished => providersTokens.colorScheme.supportSuccess;
  @override
  Color get colorBarError => providersTokens.colorScheme.supportError;
  @override
  Color get colorText => providersTokens.colorScheme.textPrimary;
  @override
  Color get colorTextHelper => providersTokens.colorScheme.textHelper;
  @override
  double get sizeHeightSmall => DimensionRawTokens.spacing02;
  @override
  double get sizeHeightBig => DimensionRawTokens.spacing03;
  @override
  double get spaceGap => DimensionRawTokens.spacing03;
}
