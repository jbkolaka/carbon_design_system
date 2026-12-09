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
import 'package:carbon_theme_contract/theme/tokens/components/carbon_notification_tokens.dart';
import 'package:material_ui/material_ui.dart';

class G100NotificationTokens extends CarbonNotificationTokens {
  final CarbonProvidersTokens providersTokens;

  G100NotificationTokens(this.providersTokens);

  @override
  Color get colorBgLowContrast => providersTokens.colorScheme.layer01;
  @override
  Color get colorBgHighContrast => providersTokens.colorScheme.bgInverseHigh;
  @override
  Color get colorTextLowContrast => providersTokens.colorScheme.textPrimary;
  @override
  Color get colorTextHighContrast => providersTokens.colorScheme.textInverse;
  @override
  Color get colorInfoBorder => providersTokens.colorScheme.supportInfo;
  @override
  Color get colorSuccessBorder => providersTokens.colorScheme.supportSuccess;
  @override
  Color get colorWarningBorder => providersTokens.colorScheme.supportWarning;
  @override
  Color get colorErrorBorder => providersTokens.colorScheme.supportError;
  @override
  double get borderWidth => DimensionRawTokens.dimensionOutOfSystem75;
  @override
  double get spacePadding => DimensionRawTokens.spacing05;
  @override
  double get spaceGap => DimensionRawTokens.spacing03;
  @override
  double get sizeIcon => DimensionRawTokens.spacing05;
}
