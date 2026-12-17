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

/// @nodoc
library;

import 'package:material_ui/material_ui.dart';
import 'package:carbon_core/components/top_bar/internal/carbon_topappbar_navigation_icon_modifier.dart';
import 'package:carbon_core/components/top_bar/carbon_top_bar.dart';
import 'package:carbon_core/components/top_bar/carbon_top_bar_action_config.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:carbon_core/components/button/carbon_button.dart';

class CarbonTopAppBarActionsModifier {
  /// Retrieves and reorders the trailing action widgets to ensure avatar is positioned last.
  ///
  /// Parameters:
  /// - [context]: The build context for accessing theme and localization
  /// - [actionsList]: The list of action configurations used to identify the avatar.
  /// - [actions]: The list of pre-built action widgets corresponding to [actionsList]
  ///
  /// Returns:
  /// - A reordered list of [Widget] with avatar positioned last (if present)
  /// - `null` if [actionsList] is null
  /// - The original [actions] list if no avatar is found
  ///
  List<Widget>? getTrailingActionList(
    BuildContext context,
    List<CarbonTopBarActionConfig>? actionsList,
    List<Widget> actions,
  ) {
    if (actionsList == null) return null;

    final avatarIndex = actionsList.indexWhere(
      (a) => a.type == CarbonTopBarActionType.avatar,
    );

    final orderedList = List<Widget>.from(actions);

    if (avatarIndex != -1) {
      final avatar = orderedList.removeAt(avatarIndex);
      orderedList.add(avatar);
    }
    return orderedList;
  }

  /// Retrieves the leading icon button for the topAppbar based on the provided action configuration.
  ///
  /// Returns `null` if [action] is null or has type [CarbonTopBarActionType.none].
  Widget? getLeadingIconButton(
    BuildContext context,
    CarbonTopBarActionConfig? action,
  ) {
    if (action == null || action.type == CarbonTopBarActionType.none)
      return null;

    final modifier = CarbonTopAppBarNavigationIconModifier();
    final isCustom = action.type == CarbonTopBarActionType.custom;

    final button = CarbonButton(
      appearance: CarbonButtonAppearance.minimal,
      icon: modifier.getNavigationIcon(action.type, action.icon),
      package: isCustom ? null : CarbonTheme.of(context).packageName,
      onPressed: () {
        action.onActionPressed?.call();
      },
    );

    return Center(
      child: isCustom
          ? button
          : Semantics(
              label: modifier.getNavigationIconLabel(
                context,
                action.type,
                action.contentDescription,
              ),
              button: true,
              onTap: action.onActionPressed,
              child: ExcludeSemantics(child: button),
            ),
    );
  }
}
