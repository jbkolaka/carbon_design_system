//
// Software Name: Carbon Design System Flutter
// SPDX-FileCopyrightText: Copyright (c) IBM Corp.
// SPDX-License-Identifier: Apache-2.0
//
// This software is distributed under the Apache-2.0 license,
// the text of which is available at https://www.apache.org/licenses/LICENSE-2.0
// or see the "LICENSE" file for more details.
//
// Software description: Flutter library of reusable graphical components
//

/// {@category Typography}
library;

import 'package:material_ui/material_ui.dart';

/// The emphasis level shared by [CarbonBodyText] and [CarbonLabelText].
enum CarbonTextWeight { defaultWeight, moderate, strong }

/// A builder used to compose an [CarbonAnnotatedText] for any typography `.rich` constructor
/// ([CarbonDisplayText.rich], [CarbonHeadingText.rich], [CarbonBodyText.rich], [CarbonLabelText.rich]),
/// letting you color only part of the text.
///
/// This is the recommended way to color part of a block of text, as it automatically manages the
/// color scoping through a stack: [withColor] pushes a color resolver before running its callback
/// and pops it once the callback returns, so nested colored blocks are restored correctly.
///
/// Use [buildCarbonAnnotatedText] to create an [CarbonAnnotatedText] from a builder block; see its
/// documentation for a usage example.
class CarbonAnnotatedTextBuilder {
  final List<CarbonAnnotatedTextSegment> _segments = [];
  final List<Color? Function(BuildContext context)> _colorResolverStack = [];

  /// Appends [text], applying the current color resolver if present.
  ///
  /// Supports `**bold**` and `[link](https://example.com)` syntax.
  void append(String text) {
    final colorResolver = _colorResolverStack.isEmpty
        ? null
        : _colorResolverStack.last;
    _segments.add(CarbonAnnotatedTextSegment(text, colorResolver));
  }

  /// Applies [colorResolver] to text appended in [block], then restores the previous resolver.
  ///
  /// The resolver runs when the text is rendered, using the consuming widget's context.
  R withColor<R>(
    Color? Function(BuildContext context) colorResolver,
    R Function() block,
  ) {
    _colorResolverStack.add(colorResolver);
    try {
      return block();
    } finally {
      _colorResolverStack.removeLast();
    }
  }
}

/// A single run of text within an [CarbonAnnotatedText], optionally colored via [colorResolver].
class CarbonAnnotatedTextSegment {
  const CarbonAnnotatedTextSegment(this.text, [this.colorResolver]);

  /// The text of this segment.
  final String text;

  /// Resolves this segment's color from a [BuildContext]. Called lazily by
  /// [CarbonAnnotatedText.resolveSpans], from the consuming widget's own `build()` method.
  final Color? Function(BuildContext context)? colorResolver;
}

/// An immutable, annotated text value produced by [buildCarbonAnnotatedText], used to color part of
/// a typography widget via its `.rich` constructor (e.g. [CarbonHeadingText.rich]).
class CarbonAnnotatedText {
  const CarbonAnnotatedText._(this._segments);

  final List<CarbonAnnotatedTextSegment> _segments;

  /// The plain, uncolored concatenation of every segment's text.
  String get plainText => _segments.map((segment) => segment.text).join();

  /// Resolves segment colors using the consuming widget's context.
  List<InlineSpan> resolveSpans(BuildContext context) {
    return _segments.map((segment) {
      final color = segment.colorResolver?.call(context);
      return TextSpan(
        text: segment.text,
        style: color == null ? null : TextStyle(color: color),
      );
    }).toList();
  }
}

/// Builds annotated text for use with a typography `.rich` constructor.
///
/// Colors are resolved from the consuming widget's context, so they follow the active theme.
///
/// Example:
/// ```dart
/// CarbonHeadingText.rich(
///   text: buildCarbonAnnotatedText((builder) {
///     builder.append('Heading with ');
///     builder.withColor(
///       (context) => CarbonTheme.of(context).colorScheme(context).contentBrandPrimary,
///       () => builder.append('colored text'),
///     );
///   }),
/// )
/// ```
CarbonAnnotatedText buildCarbonAnnotatedText(
  void Function(CarbonAnnotatedTextBuilder builder) block,
) {
  final builder = CarbonAnnotatedTextBuilder();
  block(builder);
  return CarbonAnnotatedText._(builder._segments);
}
