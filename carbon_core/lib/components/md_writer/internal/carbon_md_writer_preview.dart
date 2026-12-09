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

import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Selectable preview surface for Markdown source.
class CarbonMdWriterPreview extends StatelessWidget {
  const CarbonMdWriterPreview({
    super.key,
    required this.data,
    this.compact = false,
  });

  final String data;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).mdWriter;
    final space = theme.spaceScheme(context);

    return SingleChildScrollView(
      padding: EdgeInsets.all(compact ? space.fixedSmall : space.fixedLarge),
      child: SelectableText(
        data.trim().isEmpty ? 'Nothing to preview yet.' : data,
        style: theme.typographyTokens
            .typeBodyDefaultMedium(context)
            .copyWith(color: tokens.colorText),
      ),
    );
  }
}
