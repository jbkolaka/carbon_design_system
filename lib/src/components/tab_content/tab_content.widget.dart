import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'tab_content.props.dart';
import 'tab_content.styles.dart';

export 'tab_content.props.dart';

/// Carbon TabContent component.
///
/// Ported from Carbon React/Ember `TabContent` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CTabContent extends StatelessWidget {
  const CTabContent({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'TabContent',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
