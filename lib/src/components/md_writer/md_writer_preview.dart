import 'package:flutter/material.dart';

import '../../themes/theme.dart';
import '../../themes/variables.dart';
import '../../type/index.dart';

/// Selectable preview surface for Markdown source.
///
/// Rendering stays dependency free; the writer edits Markdown text and shows
/// the source with Carbon typography and theme colors.
class CMdWriterPreview extends StatelessWidget {
  const CMdWriterPreview({super.key, required this.data, this.compact = false});

  final String data;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return SingleChildScrollView(
      padding: EdgeInsets.all(compact ? spacing04 : spacing06),
      child: SelectableText(
        data.trim().isEmpty ? 'Nothing to preview yet.' : data,
        style: body01.copyWith(color: tokens.textPrimary),
      ),
    );
  }
}
