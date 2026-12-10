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

/// {@category Inline loading}
library;

import 'package:carbon_core/components/loading/carbon_loading.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Status of a [CarbonInlineLoading] indicator.
enum CarbonInlineLoadingStatus { inactive, active, finished, error }

/// Carbon inline loading indicator with active, finished, error, and inactive states.
class CarbonInlineLoading extends StatelessWidget {
  const CarbonInlineLoading({
    super.key,
    this.status = CarbonInlineLoadingStatus.active,
    this.description,
    this.iconDescription,
  });

  final CarbonInlineLoadingStatus status;
  final String? description;
  final String? iconDescription;

  @override
  Widget build(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).inlineLoading;
    final iconLabel =
        iconDescription ??
        (status == CarbonInlineLoadingStatus.active ? 'loading' : status.name);

    final Widget icon = switch (status) {
      CarbonInlineLoadingStatus.inactive => SizedBox(
        width: tokens.sizeIcon,
        height: tokens.sizeIcon,
      ),
      CarbonInlineLoadingStatus.active => CarbonLoading(
        active: true,
        small: true,
        withOverlay: false,
        description: iconLabel,
      ),
      CarbonInlineLoadingStatus.finished => _StatusIcon(
        size: tokens.sizeIcon,
        color: tokens.colorIconSuccess,
        foregroundColor: tokens.colorIconForeground,
        glyph: '✓',
        label: iconLabel,
      ),
      CarbonInlineLoadingStatus.error => _StatusIcon(
        size: tokens.sizeIcon,
        color: tokens.colorIconError,
        foregroundColor: tokens.colorIconForeground,
        glyph: '!',
        label: iconLabel,
      ),
    };

    return Semantics(
      liveRegion: status != CarbonInlineLoadingStatus.inactive,
      label: description ?? iconLabel,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: tokens.sizeIcon,
            height: tokens.sizeIcon,
            child: Center(child: icon),
          ),
          if (description != null) ...[
            SizedBox(width: tokens.spaceGap),
            Flexible(
              child: Text(
                description!,
                style: theme.typographyTokens
                    .typeLabelDefaultMedium(context)
                    .copyWith(color: tokens.colorText),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _StatusIcon extends StatelessWidget {
  const _StatusIcon({
    required this.size,
    required this.color,
    required this.foregroundColor,
    required this.glyph,
    required this.label,
  });

  final double size;
  final Color color;
  final Color foregroundColor;
  final String glyph;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: label,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        alignment: Alignment.center,
        child: Text(
          glyph,
          style: CarbonTheme.of(context).typographyTokens
              .typeLabelStrongSmall(context)
              .copyWith(color: foregroundColor),
        ),
      ),
    );
  }
}
