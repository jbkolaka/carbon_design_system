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

/// {@category Markdown writer}
library;

import 'package:carbon_core/components/md_writer/internal/carbon_md_writer_preview.dart';
import 'package:carbon_core/components/md_writer/internal/carbon_md_writer_toolbar.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

export 'package:carbon_core/components/md_writer/internal/carbon_md_writer_toolbar.dart'
    show CarbonMdWriterViewMode;

const String _sampleMarkdown = '''# Carbon MD writer

Write **Markdown** here and use the eye button to preview the source text.

- Use the toolbar to format text
- The preview uses Carbon typography and the active theme.

```dart
final writer = CarbonMdWriter();
```
''';

/// Markdown editor and preview surface styled with Carbon tokens.
class CarbonMdWriter extends StatefulWidget {
  const CarbonMdWriter({
    super.key,
    this.initialMarkdown = _sampleMarkdown,
    this.onChanged,
    this.compact = false,
  });

  final String initialMarkdown;
  final ValueChanged<String>? onChanged;
  final bool compact;

  @override
  State<CarbonMdWriter> createState() => _CarbonMdWriterState();
}

class _CarbonMdWriterState extends State<CarbonMdWriter> {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;
  CarbonMdWriterViewMode _viewMode = CarbonMdWriterViewMode.preview;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialMarkdown);
    _focusNode = FocusNode();
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _emit() {
    widget.onChanged?.call(_controller.text);
    setState(() {});
  }

  void _setViewMode(CarbonMdWriterViewMode mode) {
    setState(() => _viewMode = mode);
  }

  void _replace(String text, TextSelection selection) {
    _controller.value = TextEditingValue(text: text, selection: selection);
    _focusNode.requestFocus();
    _emit();
  }

  (int start, int end) _selectionRange() {
    final selection = _controller.selection;
    final length = _controller.text.length;
    final start = selection.start < 0 ? length : selection.start;
    final end = selection.end < 0 ? start : selection.end;
    return (start, end);
  }

  void _wrap(String before, String after, String placeholder) {
    final (start, end) = _selectionRange();
    final selected = start == end
        ? placeholder
        : _controller.text.substring(start, end);
    final replacement = '$before$selected$after';
    final newText = _controller.text.replaceRange(start, end, replacement);
    final cursor = start + before.length + selected.length + after.length;
    _replace(newText, TextSelection.collapsed(offset: cursor));
  }

  void _prefixLines(String prefix) {
    final (start, end) = _selectionRange();
    final text = _controller.text;
    final lines = text.split('\n');
    final firstLine = text.substring(0, start).split('\n').length - 1;
    final lastLine = text.substring(0, end).split('\n').length - 1;

    for (
      var index = firstLine;
      index <= lastLine && index < lines.length;
      index++
    ) {
      if (!lines[index].startsWith(prefix)) {
        lines[index] = '$prefix${lines[index]}';
      }
    }

    final newText = lines.join('\n');
    final cursor = _lineStart(newText, firstLine) + prefix.length;
    _replace(newText, TextSelection.collapsed(offset: cursor));
  }

  int _lineStart(String text, int lineIndex) {
    var offset = 0;
    final lines = text.split('\n');
    for (var index = 0; index < lineIndex && index < lines.length; index++) {
      offset += lines[index].length + 1;
    }
    return offset;
  }

  void _link() {
    final (start, end) = _selectionRange();
    final label = start == end
        ? 'link text'
        : _controller.text.substring(start, end);
    const url = 'https://example.com';
    final replacement = '[$label]($url)';
    final newText = _controller.text.replaceRange(start, end, replacement);
    final urlStart = start + label.length + 3;
    final urlEnd = urlStart + url.length;
    _replace(
      newText,
      TextSelection(baseOffset: urlStart, extentOffset: urlEnd),
    );
  }

  void _codeBlock() {
    final (start, end) = _selectionRange();
    final selected = start == end
        ? '// Write code here'
        : _controller.text.substring(start, end);
    final replacement = '\n```dart\n$selected\n```\n';
    final newText = _controller.text.replaceRange(start, end, replacement);
    final cursor = start + replacement.length;
    _replace(newText, TextSelection.collapsed(offset: cursor));
  }

  @override
  Widget build(BuildContext context) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).mdWriter;
    final previewOnly = _viewMode == CarbonMdWriterViewMode.preview;

    return Container(
      decoration: BoxDecoration(
        color: tokens.colorBg,
        border: previewOnly
            ? null
            : Border.all(color: tokens.colorBorder, width: tokens.borderWidth),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (!widget.compact) _buildHeader(context),
          CarbonMdWriterToolbar(
            viewMode: _viewMode,
            onViewModeChanged: _setViewMode,
            onHeading: () => _prefixLines('# '),
            onBold: () => _wrap('**', '**', 'bold text'),
            onItalic: () => _wrap('*', '*', 'italic text'),
            onLink: _link,
            onBulletedList: () => _prefixLines('- '),
            onNumberedList: () => _prefixLines('1. '),
            onQuote: () => _prefixLines('> '),
            onCode: _codeBlock,
          ),
          Expanded(child: _buildContent(context)),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    if (_viewMode == CarbonMdWriterViewMode.preview) {
      return CarbonMdWriterPreview(
        data: _controller.text,
        compact: widget.compact,
      );
    }
    return _buildEditor(context);
  }

  Widget _buildHeader(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).mdWriter;
    final colors = theme.colorScheme(context);
    final space = theme.spaceScheme(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final showCount = constraints.maxWidth >= 420;

        return Container(
          height: 48,
          padding: EdgeInsets.symmetric(horizontal: tokens.spacePadding),
          decoration: BoxDecoration(
            color: tokens.colorBg,
            border: Border(bottom: BorderSide(color: tokens.colorBorder)),
          ),
          child: Row(
            children: [
              Icon(
                Icons.description_outlined,
                size: 16,
                color: tokens.colorIcon,
              ),
              SizedBox(width: space.fixedExtraSmall),
              Flexible(
                child: Text(
                  'Markdown writer',
                  overflow: TextOverflow.ellipsis,
                  style: theme.typographyTokens
                      .typeHeadingSmall(context)
                      .copyWith(color: tokens.colorText),
                ),
              ),
              if (showCount)
                Text(
                  '${_controller.text.length} characters',
                  style: theme.typographyTokens
                      .typeLabelDefaultSmall(context)
                      .copyWith(color: colors.textHelper),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildEditor(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).mdWriter;
    final colors = theme.colorScheme(context);

    return TextField(
      controller: _controller,
      focusNode: _focusNode,
      expands: true,
      maxLines: null,
      minLines: null,
      keyboardType: TextInputType.multiline,
      textCapitalization: TextCapitalization.sentences,
      textAlignVertical: TextAlignVertical.top,
      cursorColor: colors.focus,
      style: theme.typographyTokens
          .typeBodyDefaultMedium(context)
          .copyWith(color: tokens.colorText),
      decoration: InputDecoration(
        filled: true,
        fillColor: colors.field01,
        hintText: 'Write Markdown…',
        hintStyle: theme.typographyTokens
            .typeBodyDefaultMedium(context)
            .copyWith(color: tokens.colorTextPlaceholder),
        contentPadding: EdgeInsets.all(tokens.spacePadding),
        border: OutlineInputBorder(
          borderSide: BorderSide(color: tokens.colorBorder),
          borderRadius: BorderRadius.zero,
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: tokens.colorBorder),
          borderRadius: BorderRadius.zero,
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: colors.focus),
          borderRadius: BorderRadius.zero,
        ),
      ),
      onChanged: (_) => _emit(),
    );
  }
}
