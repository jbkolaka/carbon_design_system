import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'checkbox_group.props.dart';
import 'checkbox_group.styles.dart';

export 'checkbox_group.props.dart';

/// Carbon CheckboxGroup component.
///
/// Ported from Carbon React/Ember `CheckboxGroup` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CCheckboxGroup extends StatelessWidget {
  const CCheckboxGroup({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'CheckboxGroup',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
