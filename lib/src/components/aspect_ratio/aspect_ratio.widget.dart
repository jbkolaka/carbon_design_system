import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'aspect_ratio.props.dart';
import 'aspect_ratio.styles.dart';

export 'aspect_ratio.props.dart';

/// Carbon AspectRatio component.
///
/// Ported from Carbon React/Ember `AspectRatio` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CAspectRatio extends StatelessWidget {
  const CAspectRatio({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'AspectRatio',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
