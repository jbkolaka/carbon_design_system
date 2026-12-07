import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'radio_tile.props.dart';
import 'radio_tile.styles.dart';

export 'radio_tile.props.dart';

/// Carbon RadioTile component.
///
/// Ported from Carbon React/Ember `RadioTile` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CRadioTile extends StatelessWidget {
  const CRadioTile({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'RadioTile',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
