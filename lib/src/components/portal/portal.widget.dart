import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'portal.props.dart';
import 'portal.styles.dart';

export 'portal.props.dart';

/// Carbon Portal component.
///
/// Ported from Carbon React/Ember `Portal` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CPortal extends StatelessWidget {
  const CPortal({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'Portal',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
