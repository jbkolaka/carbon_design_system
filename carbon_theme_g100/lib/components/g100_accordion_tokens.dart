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
import 'package:carbon_theme_contract/theme/tokens/components/carbon_accordion_tokens.dart';
import 'package:material_ui/material_ui.dart';

class G100AccordionTokens extends CarbonAccordionTokens {
  final CarbonProvidersTokens providersTokens;

  G100AccordionTokens(this.providersTokens);

  @override
  double get spacePaddingBlockBottomExpandContainerDefault =>
      providersTokens.spaceTokens.paddingBlock3xlarge;
  @override
  double get spacePaddingBlockBottomExpandContainerSmall =>
      providersTokens.spaceTokens.paddingBlock2xlarge;
  @override
  double get spacePaddingBlockTopExpandContainer =>
      providersTokens.spaceTokens.paddingBlockXsmall;
  @override
  Color get colorBg => providersTokens.colorScheme.layer01;
  @override
  Color get colorBorder => providersTokens.colorScheme.borderSubtle01;
  @override
  Color get colorText => providersTokens.colorScheme.textPrimary;
  @override
  Color get colorTextDisabled => providersTokens.colorScheme.textDisabled;
  @override
  Color get colorIcon => providersTokens.colorScheme.iconPrimary;
  @override
  Color get colorIconDisabled => providersTokens.colorScheme.iconSecondary;
  @override
  double get sizeIcon => DimensionRawTokens.spacing05;
  @override
  double get sizeHeaderSmall => DimensionRawTokens.spacing08;
  @override
  double get sizeHeaderMedium => DimensionRawTokens.spacing09;
  @override
  double get sizeHeaderLarge => DimensionRawTokens.spacing10;
  @override
  double get spacePaddingInline => DimensionRawTokens.spacing05;
  @override
  double get spaceColumnGap => DimensionRawTokens.spacing03;
}
