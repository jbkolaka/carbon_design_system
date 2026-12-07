import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'copy_button.props.dart';
import 'copy_button.styles.dart';

export 'copy_button.props.dart';

/// Carbon CopyButton component.
///
/// Ported from Carbon React/Ember `CopyButton` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CCopyButton extends StatelessWidget {
  const CCopyButton({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'CopyButton',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
