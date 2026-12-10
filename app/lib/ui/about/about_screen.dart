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
import 'package:get/get.dart';
import 'package:carbon_core/components/common/carbon_icon_status.dart';
import 'package:carbon_core/components/tag/carbon_tag.dart';
import 'package:carbon_core/components/typography/carbon_annotated_text.dart';
import 'package:carbon_core/components/typography/carbon_body_text.dart';
import 'package:carbon_core/components/typography/carbon_heading_text.dart';
import 'package:carbon_flutter_demo/l10n/app_localizations.dart';
import 'package:carbon_flutter_demo/ui//utilities/settings_helper.dart';
import 'package:carbon_flutter_demo/ui/about/detail/about_file_screen.dart';
import 'package:carbon_flutter_demo/ui/about/material/material_component_screen.dart';
import 'package:carbon_flutter_demo/ui/theme/theme_controller.dart';
import 'package:carbon_flutter_demo/ui/utilities/environment.dart';
import 'package:carbon_theme_contract/carbon_theme_contract.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  // TODO: correct version package insertion
  // Package Version instantiation
  PackageInfo _packageInfo = PackageInfo(
    appName: 'Unknown',
    packageName: 'Unknown',
    version: 'Unknown',
    buildNumber: 'Unknown',
  );

  EnvironmentType currentEnvironment = EnvironmentType.prod;

  @override
  void initState() {
    super.initState();
    _initPackageInfo();
    _initEnvironmentInfo();
  }

  Future<void> _initPackageInfo() async {
    final PackageInfo info = await PackageInfo.fromPlatform();
    setState(() {
      _packageInfo = info;
    });
  }

  Future<void> _initEnvironmentInfo() async {
    currentEnvironment = await Environment.getCurrentEnvironment();
    setState(() {});
  }

  Widget _buildLabeledTag(
    CarbonThemeContract currentTheme,
    String text,
    String version,
  ) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: CarbonBodyText(text: text)),
            SizedBox(width: currentTheme.spaceScheme(context).rowGapSmall),
            CarbonTag.text(
              label: version,
              status: Info(),
              appearance: CarbonTagAppearance.muted,
              size: CarbonTagSize.small,
            ),
          ],
        ),
        SizedBox(height: currentTheme.spaceScheme(context).rowGapMedium),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeController = Provider.of<ThemeController>(context);
    final currentTheme = themeController.currentTheme;
    final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
    final l10n = context.l10n;

    final versionMap = {
      l10n.app_about_details_themeCoreVersion: Environment.carbonCore,
      l10n.app_about_details_whiteThemeVersion: Environment.whiteTheme,
      l10n.app_about_details_g10ThemeVersion: Environment.g10Theme,
      l10n.app_about_details_g90ThemeVersion: Environment.g90Theme,
      l10n.app_about_details_g100ThemeVersion: Environment.g100Theme,
    };
    return ListView(
      children: [
        Column(
          children: [
            Padding(
              padding: EdgeInsetsDirectional.all(
                currentTheme.spaceScheme(context).scaledMedium,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CarbonHeadingText(
                    text: context.l10n.app_about_name_label,
                    size: CarbonHeadingTextSize.xLarge,
                  ),
                  SizedBox(
                    height: currentTheme.spaceScheme(context).rowGapSmall,
                  ),
                  CarbonBodyText(
                    text:
                        '${currentEnvironment.name[0].toUpperCase()}${currentEnvironment.name.substring(1)} version ${_packageInfo.version} (${_packageInfo.buildNumber}) - Flutter',
                    size: CarbonBodyTextSize.large,
                    weight: CarbonTextWeight.strong,
                  ),
                  SizedBox(
                    height: currentTheme.spaceScheme(context).rowGapLarge,
                  ),
                  ...versionMap.entries.map(
                    (e) => _buildLabeledTag(currentTheme, e.key, e.value),
                  ),
                ],
              ),
            ),
            ListTile(
              title: CarbonBodyText(
                text: context.l10n.app_about_legalInformation_label,
                size: CarbonBodyTextSize.large,
                weight: CarbonTextWeight.strong,
              ),
              onTap: () {
                Get.to(
                  AboutFileScreen(
                    title: context.l10n.app_about_legalInformation_label,
                    fileMenuItem: 'assets/about_legal_information.md',
                    darkModeEnabled:
                        Theme.of(context).brightness == Brightness.light,
                    previousPageTitle: context.l10n.app_bottomBar_about_label,
                  ),
                );
              },
            ),
            ListTile(
              title: CarbonBodyText(
                text: context.l10n.app_about_privacyPolicy_label,
                size: CarbonBodyTextSize.large,
                weight: CarbonTextWeight.strong,
              ),
              onTap: () {
                Get.to(
                  AboutFileScreen(
                    title: context.l10n.app_about_privacyPolicy_label,
                    fileMenuItem: 'assets/about_privacy_policy.md',
                    darkModeEnabled:
                        Theme.of(context).brightness == Brightness.light,
                    previousPageTitle: context.l10n.app_bottomBar_about_label,
                  ),
                );
              },
            ),
            ListTile(
              title: CarbonBodyText(
                text: context.l10n.app_about_changelog_label,
                size: CarbonBodyTextSize.large,
                weight: CarbonTextWeight.strong,
              ),
              onTap: () {
                Get.to(
                  AboutFileScreen(
                    title: context.l10n.app_about_changelog_label,
                    fileMenuItem: 'CHANGELOG.md',
                    darkModeEnabled:
                        Theme.of(context).brightness == Brightness.light,
                    previousPageTitle: context.l10n.app_bottomBar_about_label,
                  ),
                );
              },
            ),
            ListTile(
              title: CarbonBodyText(
                text: context.l10n.app_about_materialComponents_label,
                size: CarbonBodyTextSize.large,
                weight: CarbonTextWeight.strong,
              ),
              onTap: () {
                Get.to(
                  MaterialComponentScreen(
                    scaffoldKey: scaffoldKey,
                    title: context.l10n.app_about_materialComponents_label,
                    previousPageTitle: context.l10n.app_bottomBar_about_label,
                  ),
                );
              },
            ),
            ListTile(
              title: CarbonBodyText(
                text: context.l10n.app_about_appSettings_label,
                size: CarbonBodyTextSize.large,
                weight: CarbonTextWeight.strong,
              ),
              onTap: () {
                Get.to(SettingsHelper.openAppropriateSettings());
              },
            ),
          ],
        ),
      ],
    );
  }
}
