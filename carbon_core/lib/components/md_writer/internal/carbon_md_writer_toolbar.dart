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

/// Active mode of [CarbonMdWriter].
enum CarbonMdWriterViewMode { editor, preview }

/// Formatting toolbar for [CarbonMdWriter].
class CarbonMdWriterToolbar extends StatelessWidget {
  const CarbonMdWriterToolbar({
    super.key,
    required this.onHeading,
    required this.onBold,
    required this.onItalic,
    required this.onLink,
    required this.onBulletedList,
    required this.onNumberedList,
    required this.onQuote,
    required this.onCode,
    required this.viewMode,
    required this.onViewModeChanged,
  });

  final VoidCallback onHeading;
  final VoidCallback onBold;
  final VoidCallback onItalic;
  final VoidCallback onLink;
  final VoidCallback onBulletedList;
  final VoidCallback onNumberedList;
  final VoidCallback onQuote;
  final VoidCallback onCode;
  final CarbonMdWriterViewMode viewMode;
  final ValueChanged<CarbonMdWriterViewMode> onViewModeChanged;

  @override
  Widget build(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).mdWriter;
    final space = theme.spaceScheme(context);

    return Container(
      decoration: BoxDecoration(
        color: tokens.colorBg,
        border: viewMode == CarbonMdWriterViewMode.preview
            ? null
            : Border(bottom: BorderSide(color: tokens.colorBorder)),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: space.fixedExtraSmall,
        vertical: space.fixedTwoExtraSmall,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final inEditor = viewMode == CarbonMdWriterViewMode.editor;
          final roomy = inEditor ? constraints.maxWidth >= 340 : true;
          final row = Row(
            mainAxisSize: roomy ? MainAxisSize.max : MainAxisSize.min,
            children: [
              if (inEditor) ..._formatButtons(context),
              if (roomy)
                const Spacer()
              else
                SizedBox(width: space.fixedThreeExtraLarge),
              _viewToggleButton(context),
            ],
          );

          return roomy
              ? row
              : SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: row,
                );
        },
      ),
    );
  }

  List<Widget> _formatButtons(BuildContext context) {
    return [
      _button(context, 'Heading', Icons.title, onHeading),
      _button(context, 'Bold', Icons.format_bold, onBold),
      _button(context, 'Italic', Icons.format_italic, onItalic),
      _button(context, 'Link', Icons.link, onLink),
      _button(
        context,
        'Bulleted list',
        Icons.format_list_bulleted,
        onBulletedList,
      ),
      _button(
        context,
        'Numbered list',
        Icons.format_list_numbered,
        onNumberedList,
      ),
      _button(context, 'Quote', Icons.format_quote, onQuote),
      _button(context, 'Code block', Icons.code, onCode),
    ];
  }

  Widget _viewToggleButton(BuildContext context) {
    final inEditor = viewMode == CarbonMdWriterViewMode.editor;
    final icon = inEditor ? Icons.visibility : Icons.edit;
    final tooltip = inEditor ? 'Preview' : 'Editor';
    final nextMode = inEditor
        ? CarbonMdWriterViewMode.preview
        : CarbonMdWriterViewMode.editor;
    return _button(context, tooltip, icon, () => onViewModeChanged(nextMode));
  }

  Widget _button(
    BuildContext context,
    String tooltip,
    IconData icon,
    VoidCallback onTap,
  ) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).mdWriter;
    return Tooltip(
      message: tooltip,
      child: Semantics(
        button: true,
        label: tooltip,
        child: IconButton(
          onPressed: onTap,
          icon: Icon(icon, size: 16, color: tokens.colorIcon),
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints.tightFor(width: 32, height: 32),
        ),
      ),
    );
  }
}
