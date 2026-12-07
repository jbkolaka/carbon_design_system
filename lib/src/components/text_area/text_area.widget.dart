import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'text_area.props.dart';
import 'text_area.styles.dart';

export 'text_area.props.dart';

/// Carbon TextArea component.
///
/// Ported from Carbon React/Ember `TextArea` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CTextArea extends StatelessWidget {
  const CTextArea({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'TextArea',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
