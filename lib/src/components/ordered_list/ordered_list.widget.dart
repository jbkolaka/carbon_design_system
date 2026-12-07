import 'package:flutter/widgets.dart';
import '../../themes/theme.dart';
import 'ordered_list.props.dart';
import 'ordered_list.styles.dart';
export 'ordered_list.props.dart';

/// Carbon OrderedList component.
///
/// Ported from Carbon React `OrderedList` as a Flutter widget.
class COrderedList extends StatelessWidget {
  const COrderedList({super.key, this.child, this.label, this.disabled = false});
  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'OrderedList',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? const SizedBox.shrink(),
      ),
    );
  }
}
