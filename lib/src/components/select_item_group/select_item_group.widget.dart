import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'select_item_group.props.dart';
import 'select_item_group.styles.dart';

export 'select_item_group.props.dart';

/// Carbon SelectItemGroup component.
///
/// Ported from Carbon React/Ember `SelectItemGroup` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CSelectItemGroup extends StatelessWidget {
  const CSelectItemGroup({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'SelectItemGroup',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
