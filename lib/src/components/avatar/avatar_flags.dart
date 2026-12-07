import 'package:flutter/material.dart';

import '../../themes/variables.dart';

const double _defaultAvatarSize =
    spacing09 + spacing03;

/// Shows a country flag as the centered content of a circular avatar.
class AvatarFlags extends StatelessWidget {
  const AvatarFlags({
    super.key,
    required this.flag,
    this.size = _defaultAvatarSize,
  });

  /// Country flag, usually an emoji such as `🇰🇪`.
  final String flag;

  /// Width and height of the avatar.
  final double size;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return Container(
      width: size,
      height: size,
      foregroundDecoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: tokens.borderSubtle01,
          width: spacing01,
        ),
      ),
      child: CircleAvatar(
        backgroundColor: tokens.layerAccent01,
        child: Text(
          flag,
          style: TextStyle(
            fontSize: size * spacing07 / _defaultAvatarSize,
          ),
        ),
      ),
    );
  }
}
