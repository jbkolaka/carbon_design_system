import 'package:flutter/material.dart';

import '../button/index.dart';
import '../icon/carbon_icons/index.dart';
import '../text/index.dart';
import '../../themes/theme.dart';
import '../../themes/variables.dart';
import '../../type/index.dart';
import 'md_writer_preview.dart';
import 'md_writer_toolbar.dart';

const String _sampleMarkdown = '''# Carbon MD writer

Write **Markdown** here and use the eye button to preview the source text.

- Use the toolbar to format text
- The preview uses Carbon typography and the active theme.

```dart
final writer = CMdWriter();
```
''';

class CMdWriter extends StatefulWidget {
  const CMdWriter({
    super.key,
    this.initialMarkdown = _sampleMarkdown,
    this.onChanged,
    this.compact = false,
  });

  final String initialMarkdown;
  final ValueChanged<String>? onChanged;
  final bool compact;

  @override
  State<CMdWriter> createState() => _CMdWriterState();
}

class _CMdWriterState extends State<CMdWriter> {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;
  CMdWriterViewMode _viewMode = CMdWriterViewMode.preview;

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

  void _setViewMode(CMdWriterViewMode mode) {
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
    final url = 'https://example.com';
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
    final tokens = context.tokens;
    final compact = widget.compact;
    final previewOnly = _viewMode == CMdWriterViewMode.preview;

    return Container(
      decoration: BoxDecoration(
        color: tokens.layer01,
        border: previewOnly ? null : Border.all(color: tokens.borderSubtle01),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (!compact) _buildHeader(tokens),
          CMdWriterToolbar(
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
          Expanded(child: _buildContent(tokens, compact)),
        ],
      ),
    );
  }

  Widget _buildContent(AppThemeTokens tokens, bool compact) {
    if (_viewMode == CMdWriterViewMode.preview) {
      return CMdWriterPreview(data: _controller.text, compact: compact);
    }

    return _buildEditor(tokens);
  }

  Widget _buildHeader(AppThemeTokens tokens) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final showCount = constraints.maxWidth >= 420;

        return Container(
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: spacing05),
          decoration: BoxDecoration(
            color: tokens.layer01,
            border: Border(bottom: BorderSide(color: tokens.borderSubtle01)),
          ),
          child: Row(
            children: [
              Icon(CIcons.document, size: 16, color: tokens.iconPrimary),
              const SizedBox(width: spacing03),
              Flexible(
                child: CText(
                  data: 'Markdown writer',
                  overflow: TextOverflow.ellipsis,
                  style: heading02.copyWith(color: tokens.textPrimary),
                ),
              ),
              if (showCount)
                CText(
                  data: '${_controller.text.length} characters',
                  style: caption01.copyWith(color: tokens.textHelper),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildEditor(AppThemeTokens tokens) {
    return TextField(
      controller: _controller,
      focusNode: _focusNode,
      expands: true,
      maxLines: null,
      minLines: null,
      keyboardType: TextInputType.multiline,
      textCapitalization: TextCapitalization.sentences,
      textAlignVertical: TextAlignVertical.top,
      cursorColor: tokens.focus,
      style: bodyCompact01.copyWith(color: tokens.textPrimary),
      decoration: InputDecoration(
        filled: true,
        fillColor: tokens.field01,
        hintText: 'Write Markdown…',
        hintStyle: bodyCompact01.copyWith(color: tokens.textPlaceholder),
        contentPadding: const EdgeInsets.all(spacing05),
        border: OutlineInputBorder(
          borderSide: BorderSide(color: tokens.borderSubtle01),
          borderRadius: BorderRadius.zero,
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: tokens.borderSubtle01),
          borderRadius: BorderRadius.zero,
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: tokens.focus),
          borderRadius: BorderRadius.zero,
        ),
      ),
      onChanged: (_) => _emit(),
    );
  }
}

class CMdWriterPage extends StatelessWidget {
  const CMdWriterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return Scaffold(
      backgroundColor: tokens.background,
      appBar: AppBar(title: const Text('Carbon MD writer'), centerTitle: false),
      body: Padding(
        padding: const EdgeInsets.all(spacing06),
        child: const CMdWriter(),
      ),
    );
  }
}
