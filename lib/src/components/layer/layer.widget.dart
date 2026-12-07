import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'layer.props.dart';
import 'layer.styles.dart';

export 'layer.props.dart';

/// Carbon Layer component.
///
/// Ported from Carbon React/Ember `Layer` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CLayer extends StatelessWidget {
  const CLayer({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'Layer',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
