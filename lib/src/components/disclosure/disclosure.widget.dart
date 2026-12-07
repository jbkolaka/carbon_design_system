import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'disclosure.props.dart';
import 'disclosure.styles.dart';

export 'disclosure.props.dart';

/// Carbon Disclosure component.
///
/// Ported from Carbon React/Ember `Disclosure` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CDisclosure extends StatelessWidget {
  const CDisclosure({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'Disclosure',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
