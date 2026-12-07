import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'multi_select.props.dart';
import 'multi_select.styles.dart';

export 'multi_select.props.dart';

/// Carbon MultiSelect component.
///
/// Ported from Carbon React/Ember `MultiSelect` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CMultiSelect extends StatelessWidget {
  const CMultiSelect({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'MultiSelect',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
