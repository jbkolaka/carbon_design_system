import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'icon_indicator.props.dart';
import 'icon_indicator.styles.dart';

export 'icon_indicator.props.dart';

/// Carbon IconIndicator component.
///
/// Ported from Carbon React/Ember `IconIndicator` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CIconIndicator extends StatelessWidget {
  const CIconIndicator({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'IconIndicator',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
