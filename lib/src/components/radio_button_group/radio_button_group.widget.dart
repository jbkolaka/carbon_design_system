import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'radio_button_group.props.dart';
import 'radio_button_group.styles.dart';

export 'radio_button_group.props.dart';

/// Carbon RadioButtonGroup component.
///
/// Ported from Carbon React/Ember `RadioButtonGroup` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CRadioButtonGroup extends StatelessWidget {
  const CRadioButtonGroup({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'RadioButtonGroup',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
