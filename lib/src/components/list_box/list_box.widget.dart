import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'list_box.props.dart';
import 'list_box.styles.dart';

export 'list_box.props.dart';

/// Carbon ListBox component.
///
/// Ported from Carbon React/Ember `ListBox` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CListBox extends StatelessWidget {
  const CListBox({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'ListBox',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
