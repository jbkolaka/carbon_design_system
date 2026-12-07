import 'package:flutter/widgets.dart';
import '../../themes/theme.dart';
import 'interactive_tag.props.dart';
import 'interactive_tag.styles.dart';
export 'interactive_tag.props.dart';

/// Carbon InteractiveTag component.
///
/// Ported from Carbon React `InteractiveTag` as a Flutter widget.
class CInteractiveTag extends StatelessWidget {
  const CInteractiveTag({super.key, this.child, this.label, this.disabled = false});
  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'InteractiveTag',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? const SizedBox.shrink(),
      ),
    );
  }
}
