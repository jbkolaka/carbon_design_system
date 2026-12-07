/// Dart port of `scss/utilities/_focus-outline.scss`.
library;

import 'package:flutter/widgets.dart';

enum FocusOutlineType { border, blurred, outline, outlineCompat, invalid, reset }

BoxDecoration? focusOutlineDecoration(Color focusColor, {FocusOutlineType type = FocusOutlineType.border}) {
  switch (type) {
    case FocusOutlineType.blurred:
      return BoxDecoration(boxShadow: [BoxShadow(color: focusColor, blurRadius: 0, spreadRadius: 3)]);
    case FocusOutlineType.outline:
    case FocusOutlineType.outlineCompat:
    case FocusOutlineType.invalid:
    case FocusOutlineType.border:
      return BoxDecoration(border: Border.all(color: focusColor, width: type == FocusOutlineType.border ? 1 : 2));
    case FocusOutlineType.reset:
      return BoxDecoration(border: Border.all(color: const Color(0x00000000), width: 2));
  }
}
