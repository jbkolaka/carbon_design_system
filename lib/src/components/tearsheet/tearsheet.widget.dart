import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'tearsheet.props.dart';
import 'tearsheet.styles.dart';

export 'tearsheet.props.dart';

/// Carbon Tearsheet component.
///
/// Ported from Carbon React/Ember `Tearsheet` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CTearsheet extends StatelessWidget {
  const CTearsheet({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'Tearsheet',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
