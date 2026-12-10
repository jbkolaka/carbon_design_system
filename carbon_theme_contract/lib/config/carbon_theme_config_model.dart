/*
 * // Software Name: Carbon Design System Flutter
 * // SPDX-FileCopyrightText: Copyright (c) IBM Corp.
 * // SPDX-License-Identifier: Apache-2.0
 * //
 * // This software is distributed under the Apache-2.0 license,
 * // the text of which is available at https://www.apache.org/licenses/LICENSE-2.0
 * // or see the "LICENSE" file for more details.
 * //
 * // Software description: Flutter library of reusable graphical components
 * //
 */
import 'package:material_ui/material_ui.dart';
import 'package:carbon_theme_contract/config/component/carbon_alert_message_config_border.dart';
import 'package:carbon_theme_contract/config/component/carbon_button_config.dart';
import 'package:carbon_theme_contract/config/component/carbon_card_item_config.dart';
import 'package:carbon_theme_contract/config/component/carbon_progress_indicator_config.dart';
import 'package:carbon_theme_contract/config/component/carbon_text_input_config.dart';

class CarbonThemeConfigModel extends InheritedWidget {
  final CarbonAlertMessageConfig? alertMessage;
  final CarbonButtonConfig? button;
  final CarbonCardItemConfig? cardItem;
  final CarbonProgressIndicatorConfig? progressIndicator;
  final CarbonTextInputConfig? textInput;

  const CarbonThemeConfigModel({
    this.alertMessage,
    this.button,
    this.cardItem,
    this.textInput,
    this.progressIndicator,
    required super.child,
    super.key,
  });

  static CarbonThemeConfigModel? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<CarbonThemeConfigModel>();
  }

  @override
  bool updateShouldNotify(covariant CarbonThemeConfigModel oldWidget) {
    return alertMessage != oldWidget.alertMessage ||
        button != oldWidget.button ||
        cardItem != oldWidget.cardItem ||
        textInput != oldWidget.textInput ||
        progressIndicator != oldWidget.progressIndicator;
  }
}
