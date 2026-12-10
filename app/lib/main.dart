/*
 * Software Name : OUDS Flutter
 * SPDX-FileCopyrightText: Copyright (c) Orange SA
 * SPDX-License-Identifier: MIT
 *
 * This software is distributed under the MIT license,
 * the text of which is available at https://opensource.org/license/MIT/
 * or see the "LICENSE" file for more details.
 *
 * Software description: Flutter library of reusable graphical components
 */

import 'package:material_ui/material_ui.dart' hide GlobalMaterialLocalizations;
import 'package:material_ui/material_ui.dart' as material_ui;
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:carbon_core/l10n/gen/carbon_localizations.dart';
import 'package:carbon_flutter_demo/l10n/gen/carbon_flutter_app_localizations.dart';
import 'package:carbon_flutter_demo/ui/main_screen.dart';
import 'package:carbon_flutter_demo/ui/theme/theme_controller.dart';
import 'package:carbon_theme_contract/config/component/carbon_alert_message_config_border.dart';
import 'package:carbon_theme_contract/config/component/carbon_button_config.dart';
import 'package:carbon_theme_contract/config/component/carbon_card_item_config.dart';
import 'package:carbon_theme_contract/config/component/carbon_progress_indicator_config.dart';
import 'package:carbon_theme_contract/config/component/carbon_text_input_config.dart';
import 'package:carbon_theme_contract/config/carbon_theme_config_model.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(CarbonApplication());
}

class CarbonApplication extends StatefulWidget {
  const CarbonApplication({super.key});

  @override
  State<CarbonApplication> createState() => _CarbonApplicationState();
}

class _CarbonApplicationState extends State<CarbonApplication> {
  late ThemeController _themeController;

  @override
  void initState() {
    super.initState();
    _themeController = ThemeController(null);
  }

  @override
  void dispose() {
    _themeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<ThemeController>.value(
      value: _themeController,
      child: Consumer<ThemeController>(
        builder: (context, themeController, _) {
          return GetMaterialApp(
            title: 'Design System Toolbox',
            debugShowCheckedModeBanner: false,
            builder: (context, child) {
              return Directionality(
                textDirection: Directionality.of(context) == TextDirection.rtl
                    ? TextDirection
                          .rtl // If the language is RTL, use TextDirection.rtl
                    : TextDirection.ltr, // Otherwise, use TextDirection.ltr
                child: CarbonThemeConfigModel(
                  button: CarbonButtonConfig(
                    rounded: themeController.onBorderRadiusButtonState,
                  ),
                  textInput: CarbonTextInputConfig(
                    rounded: themeController.onBorderRadiusTextInputState,
                  ),
                  alertMessage: CarbonAlertMessageConfig(
                    rounded: themeController.onBorderRadiusAlertMessageState,
                  ),
                  cardItem: CarbonCardItemConfig(
                    rounded: themeController.onBorderRadiusCardItemState,
                  ),
                  progressIndicator: CarbonProgressIndicatorConfig(
                    rounded:
                        themeController.onBorderRadiusProgressIndicatorState,
                  ),
                  child: CarbonTheme(
                    themeContract: themeController.currentTheme,
                    themeMode: themeController.themeMode,
                    onColoredSurface: themeController.onColoredSurface,
                    child: Theme(
                      data: themeController.themeData,
                      child: child ?? Container(),
                    ),
                  ),
                ),
              );
            },
            home: const MainScreen(),
            // Localization setup
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: [
              AppLocalizations.delegate,
              CarbonLocalizations.delegate,
              material_ui.GlobalMaterialLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
            ],
            localeResolutionCallback: (locale, supportedLocales) {
              //use the system language if available
              for (var supportedLocale in supportedLocales) {
                if (supportedLocale.languageCode == locale?.languageCode) {
                  return supportedLocale;
                }
              }
              return Locale('en');
            },
          );
        },
      ),
    );
  }
}
