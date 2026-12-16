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

/// {@category Breadcrumb}
library;

import 'package:carbon_global_raw_tokens/motion_raw_tokens.dart' as motion;
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// A single level link inside a [CarbonBreadcrumb].
class CarbonBreadcrumbItem extends StatefulWidget {
  const CarbonBreadcrumbItem({
    super.key,
    required this.child,
    required this.onTap,
    this.isCurrentPage = false,
  });

  final Widget child;
  final VoidCallback onTap;
  final bool isCurrentPage;

  @override
  State<CarbonBreadcrumbItem> createState() => _CarbonBreadcrumbItemState();
}

class _CarbonBreadcrumbItemState extends State<CarbonBreadcrumbItem> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).breadcrumb;
    final bgColor = _focused ? tokens.colorBgHover : tokens.colorBgFocus;
    final textColor = widget.isCurrentPage
        ? tokens.colorLinkCurrent
        : tokens.colorLink;

    return GestureDetector(
      onTap: widget.onTap,
      onTapDown: (_) => setState(() => _focused = true),
      onTapUp: (_) => setState(() => _focused = false),
      onTapCancel: () => setState(() => _focused = false),
      child: AnimatedContainer(
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(tokens.borderRadius),
        ),
        margin: EdgeInsets.symmetric(horizontal: tokens.spaceItemGap),
        padding: EdgeInsets.all(tokens.spaceItemGap),
        duration:
            (MediaQuery.disableAnimationsOf(context) ||
                View.of(context)
                    .platformDispatcher
                    .accessibilityFeatures
                    .reduceMotion)
            ? Duration.zero
            : motion.durationFast02,
        curve: motion.motion(
          motion.EasingName.standard,
          motion.EasingMode.productive,
        ),
        child: DefaultTextStyle(
          style: theme.typographyTokens
              .typeBodyDefaultMedium(context)
              .copyWith(color: textColor),
          child: widget.child,
        ),
      ),
    );
  }
}
