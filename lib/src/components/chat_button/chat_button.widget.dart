import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'chat_button.props.dart';
import 'chat_button.styles.dart';

export 'chat_button.props.dart';

/// Carbon ChatButton component.
///
/// Ported from Carbon React/Ember `ChatButton` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CChatButton extends StatelessWidget {
  const CChatButton({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'ChatButton',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
