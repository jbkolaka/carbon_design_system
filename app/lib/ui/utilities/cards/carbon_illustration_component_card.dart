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
import 'package:carbon_core/components/typography/carbon_heading_text.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

class CarbonIllustrationComponentCard extends StatelessWidget {
  /// Creates an OUDS illustration component card.
  const CarbonIllustrationComponentCard({
    super.key,
    required this.title,
    this.customComponent,
    this.lifeCycleComponent,
    this.child,
    this.onClick,
  });

  static const double _contentHeight = 180;

  /// The optional custom widget displayed in the card (replaces image).
  final Widget? customComponent;

  /// Optional content displayed at the top trailing corner of the illustration.
  final Widget? lifeCycleComponent;

  /// The optional custom widget displayed inside the card.
  final Widget? child;

  /// The card's title displayed below the custom content.
  final String title;

  /// The action executed on card tap.
  final Function()? onClick;

  @override
  Widget build(BuildContext context) {
    final theme = CarbonTheme.of(context);

    return Card.outlined(
      elevation: CarbonTheme.of(context).elevationTokens.raised,
      //color: theme.colorScheme(context).overlayDrag,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      child: Semantics(
        button: true,
        child: InkWell(
          onTap: onClick,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: double.infinity,
                height: _contentHeight,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    ExcludeSemantics(child: customComponent),
                    if (lifeCycleComponent != null)
                      PositionedDirectional(
                        top: theme.spaceScheme(context).insetMedium,
                        end: theme.spaceScheme(context).insetMedium,
                        child: lifeCycleComponent!,
                      ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.symmetric(
                  horizontal: theme
                      .spaceScheme(context)
                      .paddingInlineExtraLarge,
                  vertical: theme.spaceScheme(context).paddingBlockLarge,
                ),
                child: CarbonHeadingText(
                  text: title,
                  size: CarbonHeadingTextSize.medium,
                ),
              ),
              if (child != null) child!,
            ],
          ),
        ),
      ),
    );
  }
}
