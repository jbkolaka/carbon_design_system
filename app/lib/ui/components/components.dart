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
import 'package:carbon_core/components/alert/carbon_alert_message.dart';
import 'package:carbon_core/components/badge/carbon_badge.dart';
import 'package:carbon_core/components/bottom_sheet/internal/carbon_bottom_sheet_defaults.dart';
import 'package:carbon_core/components/bottom_sheet/internal/carbon_bottom_sheet_theme_helper.dart';
import 'package:carbon_core/components/button/carbon_button.dart';
import 'package:carbon_core/components/checkbox/carbon_checkbox.dart';
import 'package:carbon_core/components/chip/carbon_filter_chip.dart';
import 'package:carbon_core/components/common/carbon_icon_status.dart';
import 'package:carbon_core/components/country_selector/countries.dart';
import 'package:carbon_core/components/country_selector/carbon_country_selector.dart';
import 'package:carbon_core/components/divider/carbon_divider.dart';
import 'package:carbon_core/components/form_input/internal/carbon_form_input_decoration.dart';
import 'package:carbon_core/components/form_input/carbon_phone_number_input.dart';
import 'package:carbon_core/components/form_input/carbon_text_input.dart';
import 'package:carbon_core/components/form_input/password_input/carbon_password_input.dart';
import 'package:carbon_core/components/form_input/password_input/carbon_password_input_decoration.dart';
import 'package:carbon_core/components/link/carbon_link.dart';
import 'package:carbon_core/components/list_item/leading/carbon_list_item_leading.dart';
import 'package:carbon_core/components/list_item/carbon_list_item.dart';
import 'package:carbon_core/components/navigation/carbon_bottom_bar.dart';
import 'package:carbon_core/components/pin_code_input/digit_input/carbon_digit_input.dart';
import 'package:carbon_core/components/pin_code_input/carbon_pin_code_input.dart';
import 'package:carbon_core/components/progress_indicator/carbon_progress_indicator.dart';
import 'package:carbon_core/components/radio_button/carbon_radio_button.dart';
import 'package:carbon_core/components/skeleton/carbon_skeleton.dart';
import 'package:carbon_core/components/switch/carbon_switch.dart';
import 'package:carbon_core/components/tag/carbon_tag.dart';
import 'package:carbon_core/components/top_bar/carbon_top_bar.dart';
import 'package:carbon_core/components/top_bar/carbon_top_bar_action_config.dart';
import 'package:carbon_core/components/typography/carbon_heading_text.dart';
import 'package:carbon_flutter_demo/l10n/app_localizations.dart';
import 'package:carbon_flutter_demo/ui/components/alert/alert_message_demo_screen.dart';
import 'package:carbon_flutter_demo/ui/components/alert/inline_alert_demo_screen.dart';
import 'package:carbon_flutter_demo/ui/components/badge/badge_demo_screen.dart';
import 'package:carbon_flutter_demo/ui/components/bottom_sheet/modal_bottom_sheet_demo_screen.dart';
import 'package:carbon_flutter_demo/ui/components/bottom_sheet/standard_bottom_sheet_demo_screen.dart';
import 'package:carbon_flutter_demo/ui/components/button/button_demo_screen.dart';
import 'package:carbon_flutter_demo/ui/components/button/navigation_button_demo_screen.dart';
import 'package:carbon_flutter_demo/ui/components/checkbox/checkbox_demo_screen.dart';
import 'package:carbon_flutter_demo/ui/components/checkbox/checkbox_item_demo_screen.dart';
import 'package:carbon_flutter_demo/ui/components/chip/chip_filter_demo_sreen.dart';
import 'package:carbon_flutter_demo/ui/components/chip/chip_suggestion_demo_screen.dart';
import 'package:carbon_flutter_demo/ui/components/component_container.dart';
import 'package:carbon_flutter_demo/ui/components/component_entities.dart';
import 'package:carbon_flutter_demo/ui/components/divider/divider_demo_screen.dart';
import 'package:carbon_flutter_demo/ui/components/form_input/password_input/password_input_demo_screen.dart';
import 'package:carbon_flutter_demo/ui/components/form_input/phone_number/phone_number_input_demo_screen.dart';
import 'package:carbon_flutter_demo/ui/components/form_input/text_input/text_input_demo_screen.dart';
import 'package:carbon_flutter_demo/ui/components/link/link_demo_screen.dart';
import 'package:carbon_flutter_demo/ui/components/list_item/card_item_demo_screen.dart';
import 'package:carbon_flutter_demo/ui/components/list_item/list_item_demo_screen.dart';
import 'package:carbon_flutter_demo/ui/components/list_item/small_card_item_demo_screen.dart';
import 'package:carbon_flutter_demo/ui/components/list_item/small_list_item_demo_screen.dart';
import 'package:carbon_flutter_demo/ui/components/navigation/navigation_bar_customization_utils.dart';
import 'package:carbon_flutter_demo/ui/components/navigation/navigation_bar_demo_screen.dart';
import 'package:carbon_flutter_demo/ui/components/pin_code_input/pin_code_input_demo_screen.dart';
import 'package:carbon_flutter_demo/ui/components/progress_indicator/circular_progress_indicator_demo_screen.dart';
import 'package:carbon_flutter_demo/ui/components/progress_indicator/linear_progress_indicator_demo_screen.dart';
import 'package:carbon_flutter_demo/ui/components/radio_button/radio_button_demo_screen.dart';
import 'package:carbon_flutter_demo/ui/components/radio_button/radio_button_item_demo_screen.dart';
import 'package:carbon_flutter_demo/ui/components/skeleton/skeleton_demo_screen.dart';
import 'package:carbon_flutter_demo/ui/components/switch/switch_demo_screen.dart';
import 'package:carbon_flutter_demo/ui/components/switch/switch_item_demo_screen.dart';
import 'package:carbon_flutter_demo/ui/components/tag/input_tag_demo_screen.dart';
import 'package:carbon_flutter_demo/ui/components/tag/tag_demo_screen.dart';
import 'package:carbon_flutter_demo/ui/components/top_bar/top_bar_demo_screen.dart';
import 'package:carbon_flutter_demo/ui/components/typography/typography_demo_screen.dart';
import 'package:carbon_flutter_demo/ui/components/typography/typography_enum.dart';
import 'package:carbon_flutter_demo/ui/theme/theme_controller.dart';
import 'package:carbon_flutter_demo/ui/utilities/app_assets.dart';
import 'package:carbon_flutter_demo/ui/utilities/component_life_cycle.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:provider/provider.dart';

List<Component> components(BuildContext context) {
  final theme = CarbonTheme.of(context);
  ThemeController? themeController = Provider.of<ThemeController>(
    context,
    listen: true,
  );

  return [
    VariantListComponent(
      context.l10n.app_components_alert_tech,
      ComponentContainer(
        child: CarbonAlertMessage(label: 'Label', onClose: () {}),
      ),
      context.l10n.app_components_alert_description_text,
      ComponentType.alert,
      [
        VariantComponent(
          context.l10n.app_components_alert_alertMessage_tech,
          AlertMessageDemoScreen(
            previousPageTitle: context.l10n.app_components_alert_tech,
          ),
        ),
        VariantComponent(
          context.l10n.app_components_alert_inlineAlert_tech,
          InlineAlertDemoScreen(
            previousPageTitle: context.l10n.app_components_alert_tech,
          ),
        ),
      ],
    ),
    SingleScreenComponent(
      context.l10n.app_components_badge_label,
      ComponentContainer(
        child: Column(
          children: [
            CarbonBadge.count(
              label: "1",
              size: CarbonBadgeSize.large,
              status: Negative(),
            ),
          ],
        ),
      ),
      context.l10n.app_components_badge_description_text,
      ComponentType.badge,
      BadgeDemoScreen(
        previousPageTitle: context.l10n.app_bottomBar_components_label,
      ),
    ),
    VariantListComponent(
      context.l10n.app_components_bottomSheet_tech,
      ComponentContainer(
        child: ClipRect(
          child: SizedBox(
            height: 180,
            width: double.infinity,
            child: _BottomSheetPreview(),
          ),
        ),
      ),
      context.l10n.app_components_bottomSheet_description_text,
      ComponentType.bottomSheet,
      [
        VariantComponent(
          context.l10n.app_components_bottomSheet_standardBottomSheet_tech,
          StandardBottomSheetDemoScreen(
            previousPageTitle: context.l10n.app_components_bottomSheet_tech,
          ),
        ),
        VariantComponent(
          context.l10n.app_components_bottomSheet_modalBottomSheet_tech,
          ModalBottomSheetDemoScreen(
            previousPageTitle: context.l10n.app_components_bottomSheet_tech,
          ),
        ),
      ],
    ),
    SingleScreenComponent(
      context.l10n.app_components_navigationBar_label,
      ComponentContainer(
        child: Column(
          children: [
            CarbonBottomBar(
              selectedIndex: 0,
              onDestinationSelected: (index) {},
              translucent: true,
              destinations: NavigationBarCustomizationUtils.buildItems(
                context: context,
                themeController: themeController,
              ),
            ),
          ],
        ),
      ),
      context.l10n.app_components_navigationBar_description_text,
      ComponentType.navigationBar,
      NavigationBarDemoScreen(
        previousPageTitle: context.l10n.app_bottomBar_components_label,
      ),
    ),
    VariantListComponent(
      context.l10n.app_components_button_label,
      ComponentContainer(
        child: Column(
          children: [
            CarbonButton(
              label: "Label",
              appearance: CarbonButtonAppearance.strong,
              onPressed: () {},
            ),
            SizedBox(height: theme.spaceScheme(context).fixedSmall),
            CarbonButton(
              label: "Label",
              appearance: CarbonButtonAppearance.defaultAppearance,
              onPressed: () {},
            ),
          ],
        ),
      ),
      context.l10n.app_components_button_description_text,
      ComponentType.button,
      [
        VariantComponent(
          context.l10n.app_components_button_label,
          ButtonDemoScreen(
            previousPageTitle: context.l10n.app_components_button_label,
          ),
        ),
        VariantComponent(
          context.l10n.app_components_button_navigationButton_tech,
          NavigationButtonDemoScreen(
            previousPageTitle: context.l10n.app_components_button_label,
          ),
        ),
      ],
    ),
    VariantListComponent(
      context.l10n.app_components_checkbox_label,
      ComponentContainer(
        child: Column(
          children: [
            CarbonCheckbox(value: true, onChanged: (newValue) {}),
            SizedBox(height: theme.spaceScheme(context).fixedSmall),
            CarbonCheckbox(value: false, onChanged: (newValue) {}),
          ],
        ),
      ),
      context.l10n.app_components_checkbox_description_text,
      ComponentType.checkbox,
      [
        VariantComponent(
          context.l10n.app_components_checkbox_checkbox_label,
          CheckboxDemoScreen(
            previousPageTitle: context.l10n.app_components_checkbox_label,
          ),
        ),
        VariantComponent(
          context.l10n.app_components_checkbox_checkboxItem_label,
          ControlItemDemoScreen(
            previousPageTitle: context.l10n.app_components_checkbox_label,
          ),
        ),
        VariantComponent(
          context.l10n.app_components_checkbox_indeterminateCheckbox_label,
          CheckboxDemoScreen(
            indeterminate: true,
            previousPageTitle: context.l10n.app_components_checkbox_label,
          ),
        ),
        VariantComponent(
          context.l10n.app_components_checkbox_indeterminateCheckboxItem_label,
          ControlItemDemoScreen(
            indeterminate: true,
            previousPageTitle: context.l10n.app_components_checkbox_label,
          ),
        ),
      ],
    ),
    VariantListComponent(
      context.l10n.app_components_chip_label,
      ComponentContainer(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CarbonFilterChip(
              label: "Label",
              selected: true,
              onSelected: (newValue) {},
            ),
            SizedBox(width: theme.spaceScheme(context).fixedSmall),
            CarbonFilterChip(
              label: "Label",
              selected: false,
              onSelected: (newValue) {},
            ),
          ],
        ),
      ),
      context.l10n.app_components_chip_description_text,
      ComponentType.chip,
      [
        VariantComponent(
          context.l10n.app_components_filterChip_label,
          ChipFilterDemoScreen(
            previousPageTitle: context.l10n.app_components_chip_label,
          ),
        ),
        VariantComponent(
          context.l10n.app_components_suggestionChip_label,
          ChipSuggestionDemoScreen(
            previousPageTitle: context.l10n.app_components_chip_label,
          ),
        ),
      ],
    ),
    VariantListComponent(
      context.l10n.app_components_divider_label,
      ComponentContainer(
        child: Column(children: [CarbonDivider.horizontal(length: 300)]),
      ),
      context.l10n.app_components_divider_description_text,
      ComponentType.divider,
      [
        VariantComponent(
          context.l10n.app_components_divider_horizontalDivider_label,
          DividerDemoScreen(
            vertical: false,
            previousPageTitle: context.l10n.app_components_divider_label,
          ),
        ),
        VariantComponent(
          context.l10n.app_components_divider_verticalDivider_label,
          DividerDemoScreen(
            vertical: true,
            previousPageTitle: context.l10n.app_components_divider_label,
          ),
        ),
      ],
    ),
    SingleScreenComponent(
      context.l10n.app_components_link_tech,
      ComponentContainer(
        child: Column(
          children: [CarbonLink.next(label: "Link", onPressed: () {})],
        ),
      ),
      context.l10n.app_components_link_description_text,
      ComponentType.link,
      LinkDemoScreen(
        previousPageTitle: context.l10n.app_bottomBar_components_label,
      ),
    ),
    VariantListComponent(
      context.l10n.app_components_listItem_tech,
      ComponentContainer(
        child: Column(
          children: [
            CarbonListItem(
              label: 'Label',
              description: 'Description',
              leading: CarbonListItemLeadingIcon(
                Neutral(
                  icon: AppAssets.icons.assistanceTipsAndTricks(
                    themeController,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      context.l10n.app_components_listItem_description_text,
      ComponentType.listItem,
      [
        VariantComponent(
          context.l10n.app_components_listItem_tech,
          ListItemDemoScreen(
            previousPageTitle: context.l10n.app_components_listItem_tech,
          ),
        ),
        VariantComponent(
          context.l10n.app_components_listItem_smallListItem_tech,
          SmallListItemDemoScreen(
            previousPageTitle:
                context.l10n.app_components_listItem_smallListItem_tech,
          ),
        ),
        VariantComponent(
          context.l10n.app_components_listItem_cardItem_tech,
          CardItemDemoScreen(
            previousPageTitle:
                context.l10n.app_components_listItem_cardItem_tech,
          ),
        ),
        VariantComponent(
          context.l10n.app_components_listItem_smallCardItem_tech,
          SmallCardItemDemoScreen(
            previousPageTitle:
                context.l10n.app_components_listItem_smallCardItem_tech,
          ),
        ),
      ],
    ),
    SingleScreenComponent(
      context.l10n.app_components_passwordInput_label,
      ComponentContainer(
        child: CarbonPasswordInput(
          decoration: CarbonPasswordInputDecoration(
            labelText: "Password",
            helperText:
                "Your password must be between 8 and 20 characters long.",
          ),
        ),
      ),
      context.l10n.app_components_passwordInput_description_text,
      ComponentType.passwordInput,
      PasswordInputDemoScreen(
        previousPageTitle: context.l10n.app_bottomBar_components_label,
      ),
    ),
    SingleScreenComponent(
      context.l10n.app_components_phoneNumberInput_label,
      ComponentContainer(
        child: CarbonPhoneNumberInput(
          decoration: CarbonInputDecoration(
            labelText: "Phone number",
            helperText: "Include your full number without spaces.",
            outlined: false,
          ),
          countrySelector: CountrySelector(
            countryFilter: CountryFilter.custom,
            codes: ["fr", "tn", "us"],
          ),
        ),
      ),
      context.l10n.app_components_phoneNumberInput_description_text,
      ComponentType.phoneNumberInput,
      PhoneNumberInputDemoScreen(
        previousPageTitle: context.l10n.app_bottomBar_components_label,
      ),
    ),
    SingleScreenComponent(
      context.l10n.app_components_pinCodeInput_label,
      ComponentContainer(
        child: CarbonPinCodeInput(
          controllers: [
            TextEditingController(text: "1"),
            TextEditingController(text: "1"),
            TextEditingController(text: "1"),
            TextEditingController(text: ""),
            TextEditingController(text: ""),
            TextEditingController(text: ""),
          ],
          digitInputDecoration: CarbonDigitInputDecoration(hintText: '-'),
          helperText: context
              .l10n
              .app_components_pinCodeInput_helperText_description_text_6,
        ),
      ),
      context.l10n.app_components_pinCodeInput_description_text,
      ComponentType.pinCodeInput,
      PinCodeInputDemoScreen(
        previousPageTitle: context.l10n.app_bottomBar_components_label,
      ),
    ),
    VariantListComponent(
      context.l10n.app_components_progressIndicator_tech,
      ComponentContainer(
        child: CarbonCircularProgressIndicator(
          value: 0.75,
          status: Neutral(),
          animated: false,
        ),
      ),
      context.l10n.app_components_progressIndicator_description_text,
      ComponentType.progressIndicator,
      [
        VariantComponent(
          context
              .l10n
              .app_components_progressIndicator_circularProgressIndicator_tech,
          CircularProgressIndicatorDemoScreen(
            previousPageTitle:
                context.l10n.app_components_progressIndicator_tech,
          ),
        ),
        VariantComponent(
          context
              .l10n
              .app_components_progressIndicator_linearProgressIndicator_tech,
          LinearProgressIndicatorDemoScreen(
            previousPageTitle:
                context.l10n.app_components_progressIndicator_tech,
          ),
        ),
      ],
    ),
    VariantListComponent(
      context.l10n.app_components_radioButton_label,
      ComponentContainer(
        child: Column(
          children: [
            CarbonRadioButton(
              value: true,
              onChanged: (newValue) {},
              groupValue: true,
            ),
            SizedBox(height: theme.spaceScheme(context).fixedSmall),
            CarbonRadioButton(
              value: false,
              onChanged: (newValue) {},
              groupValue: null,
            ),
          ],
        ),
      ),
      context.l10n.app_components_radioButton_description_text,
      ComponentType.radioButton,
      [
        VariantComponent(
          context.l10n.app_components_radioButton_radioButton_label,
          RadioButtonDemoScreen(
            previousPageTitle: context.l10n.app_components_radioButton_label,
          ),
        ),
        VariantComponent(
          context.l10n.app_components_radioButton_radioButtonItem_label,
          RadioButtonItemDemoScreen(
            previousPageTitle: context.l10n.app_components_radioButton_label,
          ),
        ),
      ],
    ),
    SingleScreenComponent(
      context.l10n.app_components_skeleton_label,
      ComponentContainer(
        child: SizedBox(width: 200, height: 62, child: const CarbonSkeleton()),
      ),
      context.l10n.app_components_skeleton_description_text,
      ComponentType.skeleton,
      SkeletonDemoScreen(
        previousPageTitle: context.l10n.app_bottomBar_components_label,
      ),
    ),
    VariantListComponent(
      context.l10n.app_components_switch_label,
      ComponentContainer(
        child: Column(
          children: [
            CarbonSwitch(value: true, onChanged: (newValue) {}),
            SizedBox(height: theme.spaceScheme(context).fixedSmall),
            CarbonSwitch(value: false, onChanged: (newValue) {}),
          ],
        ),
      ),
      context.l10n.app_components_switch_description_text,
      ComponentType.switchButton,
      [
        VariantComponent(
          context.l10n.app_components_switch_switch_label,
          SwitchDemoScreen(
            previousPageTitle: context.l10n.app_components_switch_label,
          ),
        ),
        VariantComponent(
          context.l10n.app_components_switch_switchItem_label,
          SwitchButtonItemDemoScreen(
            previousPageTitle: context.l10n.app_components_switch_label,
          ),
        ),
      ],
    ),
    VariantListComponent(
      context.l10n.app_components_tag_label,
      ComponentContainer(
        child: CarbonTag.text(
          label: context.l10n.app_components_common_label_label,
          status: Positive(),
        ),
      ),
      context.l10n.app_components_tag_description_text,
      ComponentType.tag,
      [
        VariantComponent(
          context.l10n.app_components_tag_tag_label,
          TagDemoScreen(
            previousPageTitle: context.l10n.app_components_tag_label,
          ),
        ),
        VariantComponent(
          context.l10n.app_components_tag_inputTag_label,
          InputTagDemoScreen(
            previousPageTitle: context.l10n.app_components_tag_label,
          ),
        ),
      ],
    ),
    SingleScreenComponent(
      context.l10n.app_components_textInput_label,
      ComponentContainer(
        child: CarbonTextField(
          decoration: CarbonInputDecoration(
            labelText: context.l10n.app_components_common_label_label,
            helperText: context.l10n.app_components_textInputHelperText_label,
            outlined: false,
          ),
        ),
      ),
      context.l10n.app_components_textInput_description_text,
      ComponentType.textInput,
      TextInputDemoScreen(
        previousPageTitle: context.l10n.app_bottomBar_components_label,
      ),
    ),
    SingleScreenComponent(
      context.l10n.app_components_topAppBar_label,
      ComponentContainer(
        child: SizedBox(
          height: CarbonTopBar.getPreferredSize(
            size: CarbonTopBarSize.small,
            expandedHeight: 100,
          ).height,
          child: CarbonTopBar(
            title: "Title",
            leadingActions: [
              CarbonTopBarActionConfig.back(
                previousPageTitle: 'Label',
                onActionPressed: () {},
              ),
            ],
            trailingActions: [
              CarbonTopBarActionConfig.icon(
                icon: AppAssets.icons.assistanceTipsAndTricks(themeController),
                onActionPressed: () {},
              ),
            ],
          ),
        ),
      ),
      context.l10n.app_components_topAppBar_description_text,
      ComponentType.topAppBar,
      TopBarDemoScreen(
        previousPageTitle: context.l10n.app_bottomBar_components_label,
      ),
    ),
    VariantListComponent(
      context.l10n.app_components_typography_tech,
      ComponentContainer(
        child: CarbonHeadingText(
          text: context.l10n.app_components_common_label_label,
          size: CarbonHeadingTextSize.large,
        ),
      ),
      context.l10n.app_components_typography_description_text,
      ComponentType.typography,
      [
        VariantComponent(
          context.l10n.app_components_typography_body_tech,
          TypographyDemoScreen(
            variant: TypographyVariant.body,
            previousPageTitle: context.l10n.app_components_typography_tech,
          ),
        ),
        VariantComponent(
          context.l10n.app_components_typography_code_tech,
          TypographyDemoScreen(
            variant: TypographyVariant.code,
            previousPageTitle: context.l10n.app_components_typography_tech,
          ),
        ),
        VariantComponent(
          context.l10n.app_components_typography_display_tech,
          TypographyDemoScreen(
            variant: TypographyVariant.display,
            previousPageTitle: context.l10n.app_components_typography_tech,
          ),
        ),
        VariantComponent(
          context.l10n.app_components_typography_heading_tech,
          TypographyDemoScreen(
            variant: TypographyVariant.heading,
            previousPageTitle: context.l10n.app_components_typography_tech,
          ),
        ),

        VariantComponent(
          context.l10n.app_components_typography_label_tech,
          TypographyDemoScreen(
            variant: TypographyVariant.label,
            previousPageTitle: context.l10n.app_components_typography_tech,
          ),
        ),
      ],
    ),
  ];
}

/// A static preview of a bottom sheet for the component list.
class _BottomSheetPreview extends StatelessWidget {
  const _BottomSheetPreview();

  @override
  Widget build(BuildContext context) {
    final themeData = CarbonBottomSheetThemeHelper.buildThemeData(context);
    return Align(
      alignment: Alignment.bottomCenter,
      child: Material(
        elevation: themeData.elevation ?? 0,
        shape: themeData.shape,
        color: themeData.backgroundColor,
        clipBehavior: Clip.antiAlias,
        child: SizedBox(
          width: double.infinity,
          height: 90,
          child: Column(
            children: [CarbonBottomSheetDefaults.dragHandle(context)],
          ),
        ),
      ),
    );
  }
}
