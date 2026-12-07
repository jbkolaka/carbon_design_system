import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'interstitial_screen.props.dart';
import 'interstitial_screen.styles.dart';

export 'interstitial_screen.props.dart';

/// Carbon InterstitialScreen component.
///
/// Ported from Carbon React/Ember `InterstitialScreen` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CInterstitialScreen extends StatelessWidget {
  const CInterstitialScreen({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'InterstitialScreen',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
