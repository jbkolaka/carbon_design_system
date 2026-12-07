library;
import 'config.dart';

/// Dart port of `packages/grid/scss/_breakpoint.scss`.


List<String> breakpointNames([Map<String, GridBreakpoint>? breakpoints]) {
  return (breakpoints ?? GridConfig.gridBreakpoints).keys.toList();
}

String? breakpointNext(String name, [Map<String, GridBreakpoint>? breakpoints]) {
  final names = breakpointNames(breakpoints);
  final i = names.indexOf(name);
  if (i == -1 || i >= names.length - 1) return null;
  return names[i + 1];
}

String? breakpointPrev(String name, [Map<String, GridBreakpoint>? breakpoints]) {
  final names = breakpointNames(breakpoints);
  final i = names.indexOf(name);
  if (i <= 0) return null;
  return names[i - 1];
}

bool isSmallestBreakpoint(String name, [Map<String, GridBreakpoint>? breakpoints]) {
  return breakpointNames(breakpoints).first == name;
}

String largestBreakpointName([Map<String, GridBreakpoint>? breakpoints]) {
  return breakpointNames(breakpoints).last;
}

String breakpointInfix(String name) => '-$name';

String breakpointForWidth(double width, [Map<String, GridBreakpoint>? breakpoints]) {
  final bps = breakpoints ?? GridConfig.gridBreakpoints;
  String current = bps.keys.first;
  for (final entry in bps.entries) {
    if (width >= entry.value.width) current = entry.key;
  }
  return current;
}

int columnCountForBreakpoint(String name, [Map<String, GridBreakpoint>? breakpoints]) {
  final bps = breakpoints ?? GridConfig.gridBreakpoints;
  return bps[name]?.columns ?? GridConfig.flexGridColumns;
}

double marginForBreakpoint(String name, [Map<String, GridBreakpoint>? breakpoints]) {
  final bps = breakpoints ?? GridConfig.gridBreakpoints;
  return bps[name]?.margin ?? 0;
}
