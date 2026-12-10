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

/// {@category Checkbox}
library;

import 'package:material_ui/material_ui.dart';
import 'package:carbon_core/components/checkbox/carbon_checkbox.dart';
import 'package:carbon_core/components/common/carbon_icon.dart';
import 'package:carbon_core/components/control/carbon_control_item.dart';

///
/// [Carbon Checkbox design guidelines](https://r.orange.fr/r/S-carbon-doc-checkbox)
///
/// **Reference design version : 2.4.0**
///
/// Checkbox item is a UI element that allows to select multiple options from a set of mutually non exclusive choices. Checkbox item covers a wider range of
/// contexts by allowing to toggle the visibility of additional text labels and icon assets.
///
/// The **checkbox item variant** can function as a simple input with a label, or it can be combined with optional elements such as helper text, a divider, or an icon,
/// allowing it to suit various use cases.
///
/// The Carbon checkbox item layout contains an [CarbonCheckbox]. By clicking on a checkbox item, the user changes the checked state of its checkbox.
///
/// In most cases, Carbon checkbox items span the entire width of the screen. Thus an horizontal padding is applied to the content.
/// This behavior can be disabled by setting the [inverted] parameter to `true`.
///
/// If you want to use a standalone checkbox please use [CarbonCheckbox].
///
/// If you need an indeterminate state for the item's checkbox, please use the [tristate] parameter.
///
/// - [value]: Controls checked state of the item's checkbox.
/// - [onChanged]:e Callback invoked on checkbox item click. If `null`, then this is passive and relies entirely on a higher-level component to control
///   the checked state.
/// - [title]: The main label of the checkbox item.
/// - [helperTitle]: Optional text displayed below the label.
/// - [icon]: Optional icon displayed in the item. By default, it has a trailing position. If [reversed] is set to `true`, it is displayed as a leading element.
/// - [reversed]: When `false`, the checkbox has a leading position and the optional [icon] has a trailing position. Otherwise, it is reversed.
/// - [readOnly]: Controls the read only state of the checkbox item. When `true` the item's checkbox is disabled but the texts and the icon remain in
///   enabled color. Note that if it is set to `true` and [enabled] is set to `false`, the checkbox item will be displayed in disabled state.
/// - [isError]: Controls the error state of the checkbox item.
/// - [enabled]: Controls the enabled state of the checkbox item. When `false`, the checkbox, the texts and the optional icon are disabled, and the item
///   will not be clickable
/// - [divider]: Controls the display of a divider at the bottom of the checkbox item.
/// - [tristate]: Controls the tristate behavior of the checkbox item.
/// - [constrainedMaxWidth]: When `true`, the item width is constrained to a maximum value defined by the design system.
///   When `false`, no specific width constraint is applied, allowing the component to size itself or follow external modifiers.
///   Defaults to `false`.
/// - [errorText]: Text shown below the checkbox item indicating an error state. Supports only strong text formatting using `**bold**`.
///   Rich text is supported only for error messages.
/// - [edgeToEdge] Controls the horizontal layout of the checkbox item. When `true`, the checkbox item is designed to span the full width of the screen or container. When `false`,
///   it is adapted for use within constrained layouts or containers with their own padding. Defaults to `true`.
/// - [skeleton]: Whether to display a skeleton in place of the checkbox item.
///
///
/// ### You can use [CarbonCheckboxItem] component in your project, customizing parameters as needed :
///
///
/// **Carbon checkbox item with icon and helper text :**
///
/// It is possible to display or hide an icon. If displayed, this option includes functionality to choose any Solaris icon.
/// It is possible to display or hide accompanying text for the main label.
///
/// ```dart
/// CarbonCheckboxItem(
///   value: isChecked,
///   title: 'Label',
///   helperTitle: 'Helper text',
///   reversed: false,
///   readOnly: false,
///   icon: CarbonIcon('assets/ic_heart/svg'),
///   isError: false,
///   divider: true,
///   edgeToEdge: true,
///   skeleton: true,
///   onChanged: (bool? value) {
///      setState(() {
///         isChecked = value;
///       });
///     },
/// );
/// ```
///
///

class CarbonCheckboxItem extends StatelessWidget {
  final bool? value;
  final ValueChanged<bool?>? onChanged;
  final String title;
  final String? helperTitle;
  final CarbonIcon? icon;
  final bool reversed;
  final bool readOnly;
  final bool isError;
  final String? errorText;
  final bool enabled;
  final bool divider;
  final bool tristate;
  final bool constrainedMaxWidth;
  final bool edgeToEdge;
  final bool skeleton;

  const CarbonCheckboxItem({
    super.key,
    required this.value,
    required this.onChanged,
    required this.title,
    this.helperTitle,
    this.icon,
    this.reversed = false,
    this.readOnly = false,
    this.isError = false,
    this.errorText,
    this.enabled = true,
    this.divider = false,
    this.tristate = false,
    this.constrainedMaxWidth = false,
    this.edgeToEdge = true,
    this.skeleton = false,
  });

  @override
  Widget build(BuildContext context) {
    return CarbonControlItem(
      text: title,
      description: helperTitle,
      icon: icon,
      error: isError,
      errorText: errorText,
      readOnly: readOnly,
      errorComponentName: "CarbonCheckboxItem",
      componentType: CarbonControlItemType.checkbox,
      divider: divider,
      constrainedMaxWidth: constrainedMaxWidth,
      reversed: reversed,
      edgeToEdge: edgeToEdge,
      skeleton: skeleton,
      onTap: onChanged != null
          ? () {
              bool? newValue;
              if (tristate) {
                if (value == true) {
                  newValue = null;
                } else if (value == null) {
                  newValue = false;
                } else {
                  newValue = true;
                }
              } else {
                newValue = !(value ?? false);
              }
              onChanged!(newValue);
            }
          : null,
      indicator: () => CarbonCheckbox(
        value: value,
        onChanged: !readOnly && onChanged != null ? onChanged : null,
        isError: isError,
        tristate: tristate,
        readOnly: readOnly,
      ),
    );
  }
}
