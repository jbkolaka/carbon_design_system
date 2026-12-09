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

/// {@category Layout}
library;

import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Density options for [CarbonLayout].
enum CarbonLayoutDensity { condensed, normal }

/// Size options for [CarbonLayout].
enum CarbonLayoutSize { xs, sm, md, lg, xl, xxl }

/// Carbon Layout wrapper applying theme padding and default text styling.
class CarbonLayout extends StatelessWidget {
  const CarbonLayout({
    super.key,
    this.child,
    this.padding,
    this.gap,
    this.direction = Axis.vertical,
    this.size = CarbonLayoutSize.md,
    this.density = CarbonLayoutDensity.normal,
    this.label,
  });

  final Widget? child;
  final EdgeInsetsGeometry? padding;
  final double? gap;
  final Axis direction;
  final CarbonLayoutSize size;
  final CarbonLayoutDensity density;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final space = theme.spaceScheme(context);
    final colors = theme.colorScheme(context);
    final content = child ?? const SizedBox.shrink();
    final padded = Padding(
      padding: padding ?? EdgeInsets.all(space.fixedMedium),
      child: content,
    );
    return Semantics(
      label: label ?? 'Layout',
      child: DefaultTextStyle.merge(
        style: TextStyle(color: colors.textPrimary),
        child: padded,
      ),
    );
  }
}
