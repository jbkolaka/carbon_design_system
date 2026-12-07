import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'options_tile.props.dart';
import 'options_tile.styles.dart';

export 'options_tile.props.dart';

/// Carbon OptionsTile component.
///
/// Ported from Carbon React/Ember `OptionsTile` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class COptionsTile extends StatelessWidget {
  const COptionsTile({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'OptionsTile',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
