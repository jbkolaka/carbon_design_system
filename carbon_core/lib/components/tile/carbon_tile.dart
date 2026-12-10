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

/// {@category Tile}
library;

import 'package:carbon_core/components/tile/internal/carbon_tile_style_modifier.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Carbon Tile container for displaying structured content blocks.
class CarbonTile extends StatelessWidget {
  const CarbonTile({
    super.key,
    this.enabled = true,
    this.title,
    this.description,
    this.label,
    this.labelSize,
    this.titleSize,
    this.descriptionSize,
    this.content,
  });

  final bool enabled;
  final String? title;
  final String? description;
  final String? label;
  final double? labelSize;
  final double? titleSize;
  final double? descriptionSize;
  final Widget? content;

  @override
  Widget build(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).tile;

    return IgnorePointer(
      ignoring: !enabled,
      child: Container(
        color: CarbonTileStyleModifier.getBackgroundColor(
          context,
          enabled: enabled,
        ),
        padding: EdgeInsets.all(tokens.spacePadding),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (label != null) ...[
              Text(
                label!,
                style: theme.typographyTokens
                    .typeLabelDefaultSmall(context)
                    .copyWith(
                      fontSize: labelSize,
                      color: CarbonTileStyleModifier.getLabelColor(
                        context,
                        enabled: enabled,
                      ),
                    ),
              ),
              SizedBox(height: tokens.spaceGap),
            ],
            if (title != null) ...[
              Text(
                title!,
                style: theme.typographyTokens
                    .typeHeadingSmall(context)
                    .copyWith(
                      fontSize: titleSize,
                      color: CarbonTileStyleModifier.getTitleColor(
                        context,
                        enabled: enabled,
                      ),
                    ),
              ),
              SizedBox(height: tokens.spaceGap),
            ],
            if (description != null) ...[
              Text(
                description!,
                style: theme.typographyTokens
                    .typeBodyDefaultMedium(context)
                    .copyWith(
                      fontSize: descriptionSize,
                      color: CarbonTileStyleModifier.getDescriptionColor(
                        context,
                        enabled: enabled,
                      ),
                    ),
              ),
              SizedBox(height: tokens.spaceGap),
            ],
            ?content,
          ],
        ),
      ),
    );
  }
}
