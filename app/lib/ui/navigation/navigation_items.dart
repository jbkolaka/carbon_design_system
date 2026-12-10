//
// Software Name: OUDS Flutter
// SPDX-FileCopyrightText: Copyright (c) Orange SA
// SPDX-License-Identifier: MIT
//
// This software is distributed under the MIT license,
// the text of which is available at https://opensource.org/license/MIT/
// or see the "LICENSE" file for more details.
//
// Software description: Flutter library of reusable graphical components
//

import 'package:material_ui/material_ui.dart';
import 'package:carbon_core/components/navigation/carbon_navigation_bar_item.dart';
import 'package:carbon_flutter_demo/l10n/app_localizations.dart';
import 'package:carbon_flutter_demo/ui/about/about_screen.dart';
import 'package:carbon_flutter_demo/ui/components/components.dart';
import 'package:carbon_flutter_demo/ui/components/components_screen.dart';
import 'package:carbon_flutter_demo/ui/theme/theme_controller.dart';
import 'package:carbon_flutter_demo/ui/tokens/token_screen.dart';
import 'package:carbon_flutter_demo/ui/tokens/tokens.dart';
import 'package:carbon_flutter_demo/ui/utilities/app_assets.dart';
import 'package:provider/provider.dart';

class NavigationItems {
  late BuildContext context;
  final ThemeController themeController;
  late List<CarbonNavigationBarItem> _destinationsStatic;
  late List<Widget> _screens;

  NavigationItems(this.context)
    : themeController = Provider.of<ThemeController>(context, listen: false) {
    _destinationsStatic = [
      CarbonNavigationBarItem(
        label: context.l10n.app_bottomBar_tokens_label,
        icon: AppAssets.icons.designToken(themeController),
      ),
      CarbonNavigationBarItem(
        label: context.l10n.app_bottomBar_components_label,
        icon: AppAssets.icons.designComponentAtom(themeController),
      ),
      CarbonNavigationBarItem(
        label: context.l10n.app_bottomBar_about_label,
        icon: AppAssets.icons.functionalStatusAndIndicatorsInfo(
          themeController,
        ),
      ),
    ];

    _screens = [
      TokensScreen(carbonTokens: tokens(context)),
      ComponentsScreen(carbonComponents: components(context)),
      const AboutScreen(),
    ];
  }

  CarbonNavigationBarItem getSelectedMenuItem(int index) {
    return _destinationsStatic[index];
  }

  List<CarbonNavigationBarItem> getBottomNavigationBarItems() {
    return _destinationsStatic;
  }

  Widget getScreens(int index) {
    return _screens[index];
  }
}
