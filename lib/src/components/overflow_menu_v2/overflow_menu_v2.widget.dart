import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'overflow_menu_v2.props.dart';
import 'overflow_menu_v2.styles.dart';

export 'overflow_menu_v2.props.dart';

/// Carbon OverflowMenuV2 component.
///
/// Ported from Carbon React/Ember `OverflowMenuV2` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class COverflowMenuV2 extends StatelessWidget {
  const COverflowMenuV2({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'OverflowMenuV2',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
