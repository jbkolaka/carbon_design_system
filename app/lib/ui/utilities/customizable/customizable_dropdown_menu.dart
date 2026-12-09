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
import 'package:carbon_core/components/typography/carbon_annotated_text.dart';
import 'package:carbon_core/components/typography/carbon_body_text.dart';
import 'package:carbon_flutter_demo/l10n/app_localizations.dart';
import 'package:carbon_flutter_demo/ui/theme/theme_controller.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:provider/provider.dart';

class CustomizationDropdownMenu<T> extends StatelessWidget {
  final String label;
  final List<T> options;
  final int selectedItemIndex;
  final String Function(T) getText;
  final Function(T, int) onSelectionChange;
  final List<Widget Function()>? itemLeadingIcons;
  final T? selectedOption;
  final bool isSelected;
  final List<T>? disabledOptions;

  const CustomizationDropdownMenu({
    super.key,
    required this.label,
    required this.options,
    required this.selectedItemIndex,
    required this.onSelectionChange,
    required this.selectedOption,
    this.itemLeadingIcons,
    required this.getText,
    this.isSelected = false,
    this.disabledOptions,
  });

  @override
  Widget build(BuildContext context) {
    final themeController = Provider.of<ThemeController>(
      context,
      listen: false,
    );
    final currentTheme = themeController.currentTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ExcludeSemantics(
          child: Padding(
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: currentTheme.spaceScheme(context).fixedMedium,
            ),
            child: CarbonBodyText(
              text: label,
              size: CarbonBodyTextSize.large,
              weight: CarbonTextWeight.strong,
            ),
          ),
        ),
        Padding(
          padding: EdgeInsetsDirectional.symmetric(
            horizontal: currentTheme.spaceScheme(context).fixedMedium,
            vertical: currentTheme.spaceScheme(context).fixedExtraSmall,
          ),
          child: Semantics(
            selected: options.contains(options[selectedItemIndex]),
            child: DropdownMenu<T>(
              initialSelection: options[selectedItemIndex],
              expandedInsets: EdgeInsets.zero,
              inputDecorationTheme: const InputDecorationTheme(isDense: true),
              textStyle: currentTheme.typographyTokens.typeBodyStrongLarge(
                context,
              ),
              onSelected: (value) {
                if (value != null) {
                  final newIndex = options.indexOf(value);
                  onSelectionChange(value, newIndex);
                }
              },
              leadingIcon: itemLeadingIcons != null
                  ? buildDropdownLeadingIcon(
                      context,
                      itemLeadingIcons,
                      selectedItemIndex,
                    )
                  : null,
              dropdownMenuEntries: List.generate(options.length, (index) {
                T currentElement = options[index];
                final isSelected = currentElement == options[selectedItemIndex];
                return DropdownMenuEntry<T>(
                  enabled:
                      disabledOptions != null &&
                          disabledOptions!.contains(currentElement)
                      ? false
                      : true,
                  labelWidget: Semantics(
                    button: true,
                    value: isSelected
                        ? context.l10n.app_common_selected_a11y
                        : context.l10n.app_common_unselected_a11y,
                    child: CarbonBodyText(
                      text: getText(currentElement),
                      size: CarbonBodyTextSize.large,
                      weight: CarbonTextWeight.strong,
                    ),
                  ),
                  value: currentElement,
                  label: getText(currentElement),
                  leadingIcon: itemLeadingIcons != null
                      ? buildDropdownLeadingIcon(
                          context,
                          itemLeadingIcons,
                          index,
                        )
                      : null,
                );
              }),
            ),
          ),
        ),
      ],
    );
  }

  Widget? buildDropdownLeadingIcon(
    BuildContext context,
    List<Widget Function()>? builders,
    int index,
  ) {
    if (builders != null && index < builders.length) {
      return Padding(
        padding: EdgeInsetsDirectional.all(
          CarbonTheme.of(context).spaceScheme(context).paddingInlineSmall,
        ),
        child: builders[index](),
      );
    }
    return null;
  }
}
