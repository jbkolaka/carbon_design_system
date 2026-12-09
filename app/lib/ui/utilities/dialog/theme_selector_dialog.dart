/*
 * Software Name : OUDS Flutter
 * SPDX-FileCopyrightText: Copyright (c) Orange SA
 * SPDX-License-Identifier: MIT
 *
 * This software is distributed under the MIT license,
 * the text of which is available at https://opensource.org/license/MIT/
 * or see the "LICENSE" file for more details.
 *
 * Software description: Flutter library of reusable graphical components for Android and iOS
 */

import 'package:material_ui/material_ui.dart';
import 'package:carbon_core/components/radio_button/carbon_radio_button_item.dart';
import 'package:carbon_flutter_demo/l10n/app_localizations.dart';
import 'package:carbon_flutter_demo/ui/theme/theme_controller.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:carbon_theme_contract/carbon_theme_contract.dart';
import 'package:carbon_theme_white/white_theme.dart';
import 'package:carbon_theme_g10/g10_theme.dart';
import 'package:carbon_theme_g90/carbon_theme_g90.dart';
import 'package:carbon_theme_g100/carbon_theme_g100.dart';
import 'package:provider/provider.dart';

/// Enum representing the available theme options.
enum ThemeSelectorOptions { white, g10, g90, g100 }

/// A dialog that allows the user to select a theme for the application.
class ThemeSelectorDialog extends StatefulWidget {
  const ThemeSelectorDialog({super.key});

  /// Displays the [ThemeSelectorDialog].
  ///
  /// This static method provides a convenient way to show the theme selection dialog.
  static void show(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return const ThemeSelectorDialog();
      },
    );
  }

  @override
  State<ThemeSelectorDialog> createState() => _ThemeSelectorDialogState();
}

/// The state for the [ThemeSelectorDialog].
class _ThemeSelectorDialogState extends State<ThemeSelectorDialog> {
  late ThemeSelectorOptions _selectedOption;

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Set the initial selected theme based on the current theme from the ThemeController.
    final themeController = Provider.of<ThemeController>(
      context,
      listen: false,
    );
    final currentTheme = themeController.currentTheme;
    if (currentTheme is G10Theme) {
      _selectedOption = ThemeSelectorOptions.g10;
    } else if (currentTheme is G90Theme) {
      _selectedOption = ThemeSelectorOptions.g90;
    } else if (currentTheme is G100Theme) {
      _selectedOption = ThemeSelectorOptions.g100;
    } else {
      _selectedOption = ThemeSelectorOptions.white;
    }
  }

  /// Handles the theme change when a radio button is selected.
  void _onThemeChanged(ThemeSelectorOptions? value) {
    if (value == null) return;

    setState(() {
      _selectedOption = value;
    });

    final themeController = Provider.of<ThemeController>(
      context,
      listen: false,
    );
    CarbonThemeContract theme;
    switch (value) {
      case ThemeSelectorOptions.white:
        theme = WhiteTheme();
        break;
      case ThemeSelectorOptions.g10:
        theme = G10Theme();
        break;
      case ThemeSelectorOptions.g90:
        theme = G90Theme();
        break;
      case ThemeSelectorOptions.g100:
        theme = G100Theme();
        break;
    }
    themeController.setTheme(theme);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        context.l10n.app_themeDialog_label,
        style: CarbonTheme.of(context).typographyTokens
            .typeHeadingMedium(context),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Radio button for the white theme.
          CarbonRadioButtonItem<ThemeSelectorOptions>(
            title: WhiteTheme().name,
            value: ThemeSelectorOptions.white,
            groupValue: _selectedOption,
            onChanged: _onThemeChanged,
            reversed: true,
          ),
          // Radio button for the gray 10 theme.
          CarbonRadioButtonItem<ThemeSelectorOptions>(
            title: G10Theme().name,
            value: ThemeSelectorOptions.g10,
            groupValue: _selectedOption,
            onChanged: _onThemeChanged,
            reversed: true,
          ),
          // Radio button for the gray 90 theme.
          CarbonRadioButtonItem<ThemeSelectorOptions>(
            title: G90Theme().name,
            value: ThemeSelectorOptions.g90,
            groupValue: _selectedOption,
            onChanged: _onThemeChanged,
            reversed: true,
          ),
          // Radio button for the gray 100 theme.
          CarbonRadioButtonItem<ThemeSelectorOptions>(
            title: G100Theme().name,
            value: ThemeSelectorOptions.g100,
            groupValue: _selectedOption,
            onChanged: _onThemeChanged,
            reversed: true,
          ),
        ],
      ),
    );
  }
}
