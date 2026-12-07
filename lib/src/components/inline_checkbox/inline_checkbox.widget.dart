import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'inline_checkbox.props.dart';
import 'inline_checkbox.styles.dart';

export 'inline_checkbox.props.dart';

/// Carbon InlineCheckbox component.
///
/// Ported from Carbon React/Ember `InlineCheckbox` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CInlineCheckbox extends StatelessWidget {
  const CInlineCheckbox({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'InlineCheckbox',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
