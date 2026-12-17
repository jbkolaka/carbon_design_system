//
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

/// @nodoc
library;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_svg/svg.dart';
import 'package:carbon_core/components/top_bar/carbon_top_bar.dart';
import 'package:carbon_core/components/top_bar/carbon_top_bar_action_config.dart';
import 'package:carbon_core/components/utilities/app_assets.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

class CarbonToolbarTopActionModifier {
  final BuildContext context;

  CarbonToolbarTopActionModifier(this.context);

  /// Generates a row of action widgets based on the provided actions configuration.
  ///
  /// This method applies business rules to limit the number of visible actions:
  /// - If an action of type 'back' is present, only one action is shown.
  /// - If the actions are leading and include a text action, up to three actions are allowed.
  ///
  ///
  /// Parameters:
  /// - [context]: The build context used to access theme and localization.
  /// - [isLeadingAction]: A boolean indicating whether these actions are on the leading side.
  /// - [actionsConfig]: The list of [CarbonTopBarActionConfig] to render.
  /// - [actions]: The list of pre-built action widgets corresponding to [actionsConfig]
  ///
  /// Returns:
  /// - A [Row] widget containing the action widgets, or null if no actions are provided.
  List<Widget>? getToolBarActions(
    bool isLeadingAction,
    List<CarbonTopBarActionConfig>? actionsConfig,
    List<Widget> actions,
  ) {
    if (actionsConfig == null || actionsConfig.isEmpty) return null;

    /// Set maximum actions
    int maxActions = 3;

    /// If an action of type 'back' is present, limit to 1
    bool hasBackAction = actionsConfig.any(
      (action) => action.type == CarbonTopBarActionType.back,
    );
    if (hasBackAction) {
      maxActions = 1;
    }

    bool hasTextAction = actionsConfig.any(
      (action) => action.type == CarbonTopBarActionType.text,
    );
    if (isLeadingAction && hasTextAction) {
      maxActions = 3;
    }

    /// Limit the actions list
    return actions.take(maxActions).toList();
  }

  Widget buildActionIcon(String? customIcon, bool enabled, bool isPressed) {
    final enabledColorToken = CarbonTheme.of(context)
        .componentsTokens(context)
        .button
        .colorContentMinimalEnabled;
    final disabledColorToken = CarbonTheme.of(context)
        .componentsTokens(context)
        .button
        .colorContentMinimalDisabled;
    final pressedColor = CarbonTheme.of(context)
        .colorScheme(context)
        .actionPressed;

    return SvgPicture.asset(
      alignment: AlignmentDirectional.center,
      width: 26,
      height: 26,
      excludeFromSemantics: true,
      matchTextDirection: true,
      customIcon ?? AppAssets.icons.functionalSocialAndEngagementHeartRecommend,
      fit: BoxFit.fill,
      colorFilter: ColorFilter.mode(
        (enabled && !isPressed)
            ? enabledColorToken
            : (enabled && isPressed)
            ? pressedColor
            : disabledColorToken,
        BlendMode.srcIn,
      ),
    );
  }

  Widget buildBackIcon(bool enabled, bool isPressed) {
    final enabledColorToken = CarbonTheme.of(context)
        .componentsTokens(context)
        .button
        .colorContentMinimalEnabled;
    final disabledColorToken = CarbonTheme.of(context)
        .componentsTokens(context)
        .button
        .colorContentMinimalDisabled;
    final pressedColor = CarbonTheme.of(context)
        .colorScheme(context)
        .actionPressed;

    return SvgPicture.asset(
      width: 28,
      height: 28,
      alignment: Alignment.center,
      excludeFromSemantics: true,
      matchTextDirection: true,
      AppAssets.icons.componentLinkPrevious,
      package: CarbonTheme.of(context).packageName,
      fit: BoxFit.contain,
      colorFilter: ColorFilter.mode(
        (enabled && !isPressed)
            ? enabledColorToken
            : (enabled && isPressed)
            ? pressedColor
            : disabledColorToken,
        BlendMode.srcIn,
      ),
    );
  }
}
