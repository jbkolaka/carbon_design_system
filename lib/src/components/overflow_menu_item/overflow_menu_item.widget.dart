import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'overflow_menu_item.props.dart';
import 'overflow_menu_item.styles.dart';

export 'overflow_menu_item.props.dart';

/// Carbon OverflowMenuItem component.
///
/// Ported from Carbon React/Ember `OverflowMenuItem` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class COverflowMenuItem extends StatelessWidget {
  const COverflowMenuItem({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'OverflowMenuItem',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
