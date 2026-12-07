import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'icon_button.props.dart';
import 'icon_button.styles.dart';

export 'icon_button.props.dart';

/// Carbon IconButton component.
///
/// Ported from Carbon React/Ember `IconButton` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CIconButton extends StatelessWidget {
  const CIconButton({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'IconButton',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
