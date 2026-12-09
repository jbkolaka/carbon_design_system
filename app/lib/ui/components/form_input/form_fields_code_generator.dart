/*
 * // Software Name: OUDS Flutter
 * // SPDX-FileCopyrightText: Copyright (c) Orange SA
 * // SPDX-License-Identifier: MIT
 * //
 * // This software is distributed under the MIT license,
 * // the text of which is available at https://opensource.org/license/MIT/
 * // or see the "LICENSE" file for more details.
 * //
 * // Software description: Flutter library of reusable graphical components
 * //
 */
import 'package:material_ui/material_ui.dart';
import 'package:carbon_flutter_demo/ui/components/form_input/form_fields_customization.dart';
import 'package:carbon_flutter_demo/ui/components/form_input/form_fields_enum.dart';

class FormFieldsCodeGenerator {
  static String updateCode(
    BuildContext context,
    FormFieldsTypeEnum inputTypeEnum,
  ) {
    final FormFieldsCustomizationState? state = FormFieldsCustomization.of(
      context,
    );
    String boolPropertiesCode = generateBoolPropertiesCode(
      state,
      inputTypeEnum,
    );
    String linkCode = generateLinkCode(state);
    String controllerAndFocusPropertiesCode =
        "controller: controller,\nfocusNode: textInputFocus,";
    List<String> codeParts;

    String decoration = decorationCode(
      context,
      state?.labelText ?? '',
      state?.suffixText ?? '',
      state?.prefixText ?? '',
      state?.placeholderText ?? '',
      state?.helperText ?? '',
      state?.hasTrailingIcon,
      state?.hasLeadingIcon,
      state?.trailingIconTinted ?? true,
      state?.leadingIconTinted ?? true,
      state?.hasLoader ?? false,
      state?.hasOutlined ?? false,
      state?.hasError == true,
      state?.hasConstrainedMaxWidth ?? false,
      inputTypeEnum,
    );

    switch (inputTypeEnum) {
      case FormFieldsTypeEnum.textInput:
        codeParts = [
          "CarbonTextField(",
          controllerAndFocusPropertiesCode,
          if (boolPropertiesCode.trim().isNotEmpty) boolPropertiesCode,
          linkCode,
          decoration,
          "),",
        ];
        break;
      case FormFieldsTypeEnum.phoneNumberInput:
        codeParts = [
          "CarbonPhoneNumberInput(",
          if (boolPropertiesCode.trim().isNotEmpty) boolPropertiesCode,
          decoration,
          "),",
        ];
        break;
      case FormFieldsTypeEnum.passwordInput:
        codeParts = [
          "CarbonPasswordInput(",
          controllerAndFocusPropertiesCode,
          if (boolPropertiesCode.trim().isNotEmpty) boolPropertiesCode,
          decoration,
          "),",
        ];
        break;
    }

    return codeParts.join("\n");
  }

  static String generateLinkCode(FormFieldsCustomizationState? state) {
    return "helperLink:\nCarbonLink(\n"
        " label: '${state?.helperLinkText}',\n"
        " onPressed: () {},\n),";
  }

  static String generateBoolPropertiesCode(
    FormFieldsCustomizationState? state,
    FormFieldsTypeEnum inputTypeEnum,
  ) {
    if (state == null) return "";

    List<String> lines = [];

    if (state.hasEnabled != true) {
      lines.add('enabled: false,');
    }

    if (state.hasReadOnly == true) {
      lines.add('readOnly: true,');
    }

    if (state.hasCountrySelector == true &&
        inputTypeEnum == FormFieldsTypeEnum.phoneNumberInput) {
      lines.add(
        'countrySelector: CountrySelector(countryFilter:\n CountryFilter.custom,\n codes: ["fr", "tn", "us"],\n onCountryChanged: (country) {},\n ),',
      );
    }
    if (state.hasSkeleton == true) {
      lines.add('skeleton: true,');
    }

    return lines.join("\n");
  }

  static String decorationCode(
    BuildContext context,
    String label,
    String suffix,
    String prefix,
    String hintText,
    String helperText,
    bool? suffixIcon,
    bool? prefixIcon,
    bool trailingIconTinted,
    bool leadingIconTinted,
    bool hasLoader,
    bool? hasOutlined,
    bool hasError,
    bool hasConstrainedMaxWidth,
    FormFieldsTypeEnum inputTypeEnum,
  ) {
    List<String> lines = [];

    if (hasOutlined == true) lines.add('  outlined: true,');
    if (label.trim().isNotEmpty) lines.add('  labelText: "$label",');
    if (suffix.trim().isNotEmpty) lines.add('  suffix: "$suffix",');
    if (prefix.trim().isNotEmpty) lines.add('  prefix: "$prefix",');
    if (hintText.trim().isNotEmpty) lines.add('  hintText: "$hintText",');
    if (helperText.trim().isNotEmpty) lines.add('  helperText: "$helperText",');
    if (hasLoader) lines.add('  loader: true,');

    String decorationClass = "CarbonInputDecoration";

    switch (inputTypeEnum) {
      case FormFieldsTypeEnum.phoneNumberInput:
        if (prefixIcon == true) {
          lines.add("  prefixIcon: CarbonIcon('assets/ic_heart.svg'),");
        }
        break;
      case FormFieldsTypeEnum.passwordInput:
        decorationClass = "CarbonPasswordInputDecoration";
        if (prefixIcon == true) lines.add("  prefixIcon: true,");
        if (hasError) lines.add('  errorText: "Please enter your password.",');
        break;
      default:
        if (suffixIcon == true) {
          lines.add(
            "  suffixIcon: CarbonTextInputSuffixIconButton(\n    icon: CarbonIcon('AppAssets.icons.assistanceTipsAndTricks', tinted: $trailingIconTinted),\n    onPressed: () {},\n  ),",
          );
        }
        if (prefixIcon == true) {
          lines.add(
            "  prefixIcon: CarbonIcon(${leadingIconTinted ? 'AppAssets.icons.assistanceTipsAndTricks' : 'AppAssets.icons.icUntintedSquare'}, tinted: $leadingIconTinted),",
          );
        }
        if (hasError) lines.add('  errorText: "This field can’t..",');
        if (hasConstrainedMaxWidth == true) {
          lines.add('  hasConstrainedMaxWidth: true,');
        }
    }

    if (lines.isEmpty) return "decoration: $decorationClass(),";

    return "decoration: $decorationClass(\n${lines.join("\n")}\n ),";
  }
}
