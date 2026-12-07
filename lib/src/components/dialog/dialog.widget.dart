import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'dialog.props.dart';
import 'dialog.styles.dart';

export 'dialog.props.dart';

/// Carbon Dialog component.
///
/// Ported from Carbon React/Ember `Dialog` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CDialog extends StatelessWidget {
  const CDialog({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'Dialog',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
