import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'select_item.props.dart';
import 'select_item.styles.dart';

export 'select_item.props.dart';

/// Carbon SelectItem component.
///
/// Ported from Carbon React/Ember `SelectItem` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CSelectItem extends StatelessWidget {
  const CSelectItem({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'SelectItem',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
