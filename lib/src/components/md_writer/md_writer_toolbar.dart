import 'package:flutter/material.dart';

import '../button/index.dart';
import '../icon/carbon_icons/index.dart';
import '../../themes/theme.dart';
import '../../themes/variables.dart';

enum CMdWriterViewMode { editor, preview }

class CMdWriterToolbar extends StatelessWidget {
  const CMdWriterToolbar({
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
  final CMdWriterViewMode viewMode;
  final ValueChanged<CMdWriterViewMode> onViewModeChanged;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return Container(
      decoration: BoxDecoration(
        color: tokens.layer01,
        border: viewMode == CMdWriterViewMode.preview
            ? null
            : Border(bottom: BorderSide(color: tokens.borderSubtle01)),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: spacing03,
        vertical: spacing02,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final inEditor = viewMode == CMdWriterViewMode.editor;
          final roomy = inEditor ? constraints.maxWidth >= 340 : true;
          final row = Row(
            mainAxisSize: roomy ? MainAxisSize.max : MainAxisSize.min,
            children: [
              if (inEditor) ..._formatButtons(context),
              if (roomy) const Spacer() else const SizedBox(width: spacing09),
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
      _button(context, 'Heading', CIcons.textCreation, onHeading),
      _button(context, 'Bold', CIcons.textBold, onBold),
      _button(context, 'Italic', CIcons.textItalic, onItalic),
      _button(context, 'Link', CIcons.link, onLink),
      _button(context, 'Bulleted list', CIcons.listBulleted, onBulletedList),
      _button(context, 'Numbered list', CIcons.listNumbered, onNumberedList),
      _button(context, 'Quote', CIcons.quotes, onQuote),
      _button(context, 'Code block', CIcons.code, onCode),
    ];
  }

  Widget _viewToggleButton(BuildContext context) {
    final tokens = context.tokens;
    final inEditor = viewMode == CMdWriterViewMode.editor;
    final icon = inEditor ? CIcons.view : CIcons.edit;
    final tooltip = inEditor ? 'Preview' : 'Editor';
    final nextMode = inEditor
        ? CMdWriterViewMode.preview
        : CMdWriterViewMode.editor;

    return Tooltip(
      message: tooltip,
      child: Semantics(
        button: true,
        label: tooltip,
        child: CButton.icon(
          kind: CButtonKind.ghost,
          size: CButtonSize.sm,
          onTap: () => onViewModeChanged(nextMode),
          icon: Icon(icon, size: 16, color: tokens.iconPrimary),
        ),
      ),
    );
  }

  Widget _button(
    BuildContext context,
    String tooltip,
    IconData icon,
    VoidCallback onTap,
  ) {
    final tokens = context.tokens;

    return Tooltip(
      message: tooltip,
      child: Semantics(
        button: true,
        label: tooltip,
        child: CButton.icon(
          kind: CButtonKind.ghost,
          size: CButtonSize.sm,
          onTap: onTap,
          icon: Icon(icon, size: 16, color: tokens.iconPrimary),
        ),
      ),
    );
  }
}
