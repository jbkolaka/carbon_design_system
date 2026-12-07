import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../themes/theme.dart';
import '../button/index.dart';
import 'code_snippet.props.dart';
import 'code_snippet.styles.dart';

export 'code_snippet.props.dart';

/// Carbon CodeSnippet.
///
/// Mirrors `carbon-components-ember`'s `<CodeSnippet>` (single/multi/inline).
class CCodeSnippet extends StatefulWidget {
  const CCodeSnippet({
    super.key,
    required this.code,
    this.type = CCodeSnippetType.single,
    this.ariaLabel = 'Copy to clipboard',
    this.feedback = 'Copied!',
    this.hideCopyButton = false,
    this.wrapText = false,
    this.minCollapsedRows = 3,
    this.maxCollapsedRows = 15,
    this.showMoreText = 'Show more',
    this.showLessText = 'Show less',
  });

  final String code;
  final CCodeSnippetType type;
  final String ariaLabel;
  final String feedback;
  final bool hideCopyButton;
  final bool wrapText;
  final int minCollapsedRows;
  final int maxCollapsedRows;
  final String showMoreText;
  final String showLessText;

  @override
  State<CCodeSnippet> createState() => _CCodeSnippetState();
}

class _CCodeSnippetState extends State<CCodeSnippet> {
  bool _copied = false;
  bool _expanded = false;

  Future<void> _copy() async {
    await Clipboard.setData(ClipboardData(text: widget.code));
    if (!mounted) return;
    setState(() => _copied = true);
    Future.delayed(CCodeSnippetStyles.feedbackDuration, () {
      if (mounted) setState(() => _copied = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    if (widget.type == CCodeSnippetType.inline) {
      final code = Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        color: tokens.layer01,
        child: Text(
          widget.code,
          style: TextStyle(
            fontFamily: 'monospace',
            fontSize: CCodeSnippetStyles.fontSize,
            color: tokens.textPrimary,
          ),
        ),
      );
      if (widget.hideCopyButton) return code;
      return Tooltip(
        message: _copied ? widget.feedback : widget.ariaLabel,
        child: InkWell(onTap: _copy, child: code),
      );
    }

    final isMulti = widget.type == CCodeSnippetType.multi;
    final lines = widget.code.split('\n');
    final canExpand = isMulti && lines.length > widget.maxCollapsedRows;
    final visibleCode = (!isMulti || _expanded || !canExpand)
        ? widget.code
        : lines.take(widget.maxCollapsedRows).join('\n');

    return Container(
      decoration: BoxDecoration(
        color: tokens.layer01,
        border: Border.all(color: tokens.borderSubtle01),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: widget.wrapText ? Axis.vertical : Axis.horizontal,
                  padding: const EdgeInsets.all(CCodeSnippetStyles.padding),
                  child: SelectableText(
                    visibleCode,
                    style: TextStyle(
                      fontFamily: 'monospace',
                      fontSize: CCodeSnippetStyles.fontSize,
                      height: CCodeSnippetStyles.lineHeight,
                      color: tokens.textPrimary,
                    ),
                  ),
                ),
              ),
              if (!widget.hideCopyButton)
                Padding(
                  padding: const EdgeInsets.all(4),
                  child: CButton.icon(
                    icon: Icon(_copied ? Icons.check : Icons.copy, size: 16),
                    kind: CButtonKind.ghost,
                    size: CButtonSize.sm,
                    onTap: _copy,
                  ),
                ),
            ],
          ),
          if (canExpand)
            Align(
              alignment: Alignment.centerLeft,
              child: CButton(
                label: _expanded ? widget.showLessText : widget.showMoreText,
                kind: CButtonKind.ghost,
                size: CButtonSize.sm,
                onTap: () => setState(() => _expanded = !_expanded),
              ),
            ),
        ],
      ),
    );
  }
}
