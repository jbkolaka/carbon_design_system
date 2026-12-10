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

/// {@category Code snippet}
library;

import 'package:carbon_core/components/button/carbon_button.dart';
import 'package:carbon_core/components/code_snippet/internal/carbon_code_snippet_style_modifier.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Display variant for [CarbonCodeSnippet].
enum CarbonCodeSnippetType { single, multi, inline }

/// Carbon CodeSnippet widget supporting single-line, multi-line, and inline code.
class CarbonCodeSnippet extends StatefulWidget {
  const CarbonCodeSnippet({
    super.key,
    required this.code,
    this.type = CarbonCodeSnippetType.single,
    this.semanticsLabel = 'Copy to clipboard',
    this.feedback = 'Copied!',
    this.hideCopyButton = false,
    this.wrapText = false,
    this.minCollapsedRows = 3,
    this.maxCollapsedRows = 15,
    this.showMoreText = 'Show more',
    this.showLessText = 'Show less',
  });

  final String code;
  final CarbonCodeSnippetType type;
  final String semanticsLabel;
  final String feedback;
  final bool hideCopyButton;
  final bool wrapText;
  final int minCollapsedRows;
  final int maxCollapsedRows;
  final String showMoreText;
  final String showLessText;

  @override
  State<CarbonCodeSnippet> createState() => _CarbonCodeSnippetState();
}

class _CarbonCodeSnippetState extends State<CarbonCodeSnippet> {
  bool _copied = false;
  bool _expanded = false;

  Future<void> _copy() async {
    await Clipboard.setData(ClipboardData(text: widget.code));
    if (!mounted) return;
    setState(() => _copied = true);
    Future.delayed(CarbonCodeSnippetStyleModifier.feedbackDuration, () {
      if (mounted) setState(() => _copied = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).codeSnippet;

    if (widget.type == CarbonCodeSnippetType.inline) {
      final code = Container(
        padding: EdgeInsets.symmetric(
          horizontal: tokens.spaceInlinePaddingInline,
          vertical: tokens.spaceInlinePaddingBlock,
        ),
        color: tokens.colorBg,
        child: Text(
          widget.code,
          style: CarbonCodeSnippetStyleModifier.getCodeTextStyle(context),
        ),
      );
      if (widget.hideCopyButton) return code;
      return Tooltip(
        message: _copied ? widget.feedback : widget.semanticsLabel,
        child: InkWell(onTap: _copy, child: code),
      );
    }

    final isMulti = widget.type == CarbonCodeSnippetType.multi;
    final lines = widget.code.split('\n');
    final canExpand = isMulti && lines.length > widget.maxCollapsedRows;
    final visibleCode = (!isMulti || _expanded || !canExpand)
        ? widget.code
        : lines.take(widget.maxCollapsedRows).join('\n');

    return Container(
      decoration: CarbonCodeSnippetStyleModifier.getBoxDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: widget.wrapText
                      ? Axis.vertical
                      : Axis.horizontal,
                  padding: EdgeInsets.all(tokens.spacePadding),
                  child: SelectableText(
                    visibleCode,
                    style: CarbonCodeSnippetStyleModifier.getCodeTextStyle(
                      context,
                    ),
                  ),
                ),
              ),
              if (!widget.hideCopyButton)
                Padding(
                  padding: EdgeInsets.all(
                    theme.spaceScheme(context).fixedTwoExtraSmall,
                  ),
                  child: Tooltip(
                    message: _copied ? widget.feedback : widget.semanticsLabel,
                    child: IconButton(
                      onPressed: _copy,
                      icon: Icon(
                        _copied ? Icons.check : Icons.copy,
                        size: theme.sizeScheme(context).iconDecorativeSmall,
                        color: tokens.colorIcon,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          if (canExpand)
            Align(
              alignment: Alignment.centerLeft,
              child: CarbonButton.small(
                label: _expanded ? widget.showLessText : widget.showMoreText,
                appearance: CarbonButtonAppearance.minimal,
                onPressed: () => setState(() => _expanded = !_expanded),
              ),
            ),
        ],
      ),
    );
  }
}
