import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'side_panel.props.dart';
import 'side_panel.styles.dart';

export 'side_panel.props.dart';

/// Carbon SidePanel component.
///
/// Ported from Carbon React/Ember `SidePanel` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CSidePanel extends StatelessWidget {
  const CSidePanel({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'SidePanel',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
