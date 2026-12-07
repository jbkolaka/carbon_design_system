/// Dart port of layout breakpoint API from `packages/layout/index.ts`.
library;

import 'convert.dart';

enum BreakpointName { sm, md, lg, xlg, max }

class Breakpoint {
  const Breakpoint({required this.width, required this.columns, required this.margin});

  /// Width in logical pixels (rem-converted from Carbon px/rem values).
  final double width;
  final int columns;
  final double margin;
}

final Map<BreakpointName, Breakpoint> breakpoints = {
  BreakpointName.sm: Breakpoint(width: rem(320) * baseFontSize, columns: 4, margin: 0),
  BreakpointName.md: Breakpoint(width: rem(672) * baseFontSize, columns: 8, margin: rem(16) * baseFontSize),
  BreakpointName.lg: Breakpoint(width: rem(1056) * baseFontSize, columns: 16, margin: rem(16) * baseFontSize),
  BreakpointName.xlg: Breakpoint(width: rem(1312) * baseFontSize, columns: 16, margin: rem(16) * baseFontSize),
  BreakpointName.max: Breakpoint(width: rem(1584) * baseFontSize, columns: 16, margin: rem(24) * baseFontSize),
};

String breakpointUp(BreakpointName name) => '@media (min-width: ${breakpoints[name]!.width}px)';
String breakpointDown(BreakpointName name) => '@media (max-width: ${breakpoints[name]!.width}px)';
String breakpoint(BreakpointName name) => breakpointUp(name);
