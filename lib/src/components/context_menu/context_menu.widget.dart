import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'context_menu.props.dart';
import 'context_menu.styles.dart';

export 'context_menu.props.dart';

/// Carbon ContextMenu component.
///
/// Ported from Carbon React/Ember `ContextMenu` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CContextMenu extends StatelessWidget {
  const CContextMenu({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'ContextMenu',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
