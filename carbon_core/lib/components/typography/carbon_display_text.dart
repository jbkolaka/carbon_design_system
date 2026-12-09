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
import 'package:carbon_core/components/typography/internal/carbon_typography_size_modifier.dart';
import 'package:carbon_core/components/typography/carbon_annotated_text.dart';
import 'package:carbon_core/components/utilities/markdown_span_builder.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

/// The available sizes for [CarbonDisplayText].
enum CarbonDisplayTextSize { large, medium, small }

///
/// [Carbon Display Design Guidelines](https://r.orange.fr/r/S-carbon-doc-typography-display)
///
/// **Reference design version : 1.0.0**
///
/// Display styles are intended for high-impact content such as landing pages, marketing campaigns, and key messages. Their large type sizes help capture
/// attention and establish strong visual emphasis.
/// Variants automatically adapt across breakpoints to maintain a consistent visual hierarchy on every screen size.
/// Use them sparingly to preserve their impact and effectiveness.
///
/// Use this widget instead of a plain [Text] with a hardcoded [TextStyle] so the text always
/// renders with the token defined by the active theme.
///
/// ```dart
/// CarbonDisplayText(
///   text: 'Welcome',
///   size: CarbonDisplayTextSize.large
/// )
/// ```
///
/// A color override can be provided when the default theme color is not suitable, for example when
/// the text is displayed on a colored surface:
///
/// ```dart
/// CarbonDisplayText(
///   text: 'Welcome',
///   size: CarbonDisplayTextSize.large,
///   colorBuilder: (context) =>
///       CarbonTheme.of(context).colorScheme(context).contentDefault,
/// )
/// ```
///
/// Multiple colors can be used simultaneously within the same text.
/// The `.rich` constructor ([CarbonDisplayText.rich]) is exposed to color only part of the text. Build the `.rich`
/// constructor's `text` argument with [buildCarbonAnnotatedText].
///
/// The user must ensure that the contrast between the colors used meets current accessibility standards
/// and that the colors align with the brand’s and its entity’s visual identity.
///
/// ```dart
/// CarbonDisplayText.rich(
///   text: buildCarbonAnnotatedText((builder) {
///     builder.append('Welcome ');
///     builder.withColor((context) => color, () => builder.append('back'));
///   }),
/// )
/// ```
///
class CarbonDisplayText extends StatelessWidget {
  /// The text to display. Empty when built via [CarbonDisplayText.rich].
  final String text;

  /// Resolves the base color with this widget's context on each build.
  ///
  /// Use this callback for theme color tokens instead of resolving them before
  /// constructing the widget. If absent or returning null, the theme's
  /// `contentDefault` color is used. Annotated segment colors take priority.
  ///
  /// ```dart
  /// CarbonDisplayText(
  ///   text: 'Saved',
  ///   colorBuilder: (context) =>
  ///       CarbonTheme.of(context).colorScheme(context).contentStatusPositive,
  /// )
  /// ```
  final Color? Function(BuildContext context)? colorBuilder;

  /// The size of the display text, see [CarbonDisplayTextSize]. Defaults to [CarbonDisplayTextSize.large].
  final CarbonDisplayTextSize size;

  /// An optional maximum number of lines for the text to span, wrapping if necessary.
  /// If the text exceeds the given number of lines, it will be truncated according to [overflow] and
  /// [softWrap].
  final int? maxLines;

  /// Alignment of the text within the lines of the paragraph. See [TextAlign].
  final TextAlign? textAlign;

  /// How visual overflow should be handled.
  final TextOverflow? overflow;

  /// Whether the text should break at soft line breaks. If false, the glyphs in the
  /// text will be positioned as if there was unlimited horizontal space. If [softWrap] is false,
  /// [overflow] and [TextAlign] may have unexpected effects.
  final bool? softWrap;

  /// When set (via [CarbonDisplayText.rich]), builds the content from these annotated spans instead
  /// of the plain [text].
  final CarbonAnnotatedText? _annotatedText;

  /// Creates an [CarbonDisplayText].
  const CarbonDisplayText({
    super.key,
    required this.text,
    this.colorBuilder,
    this.size = CarbonDisplayTextSize.large,
    this.maxLines,
    this.textAlign,
    this.overflow,
    this.softWrap,
  }) : _annotatedText = null;

  /// Creates an [CarbonDisplayText] whose content is composed of multiple spans, some of which can
  /// be colored independently of the others. Build [text] with [buildCarbonAnnotatedText] to color
  /// part of the text, e.g. to highlight a word or phrase.
  const CarbonDisplayText.rich({
    super.key,
    required CarbonAnnotatedText text,
    this.colorBuilder,
    this.size = CarbonDisplayTextSize.large,
    this.maxLines,
    this.textAlign,
    this.overflow,
    this.softWrap,
  }) : text = '',
       _annotatedText = text;

  /// Returns the [TextStyle] associated with [size] in the active theme.
  @protected
  TextStyle textStyle(BuildContext context) {
    final typography = CarbonTheme.of(context).typographyTokens;
    switch (size) {
      case CarbonDisplayTextSize.large:
        return typography.typeDisplayLarge(context);
      case CarbonDisplayTextSize.medium:
        return typography.typeDisplayMedium(context);
      case CarbonDisplayTextSize.small:
        return typography.typeDisplaySmall(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final style = textStyle(context);
    final definedColor =
        colorBuilder?.call(context) ??
        CarbonTheme.of(context).colorScheme(context).contentDefault;
    final annotatedText = _annotatedText;
    final Text textWidget;
    // Every span (or the plain text) is run through the markdown span builder so bold, underline
    // bold and links are always supported, whether the text is plain or annotated with colors.
    final List<InlineSpan> children;
    if (annotatedText != null) {
      children = annotatedText.resolveSpans(context).map((span) {
        final segmentColor = span.style?.color ?? definedColor;
        return MarkdownSpanBuilder.buildRichText(
          context,
          span.toPlainText(),
          baseStyle: style.copyWith(color: segmentColor),
        );
      }).toList();

      textWidget = Text.rich(
        TextSpan(
          style: style.copyWith(color: definedColor),
          children: children,
        ),
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
        softWrap: softWrap,
      );
    } else {
      textWidget = Text(
        text,
        style: style.copyWith(color: definedColor),
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
        softWrap: softWrap,
      );
    }

    final typographySizeModifier = CarbonTypographySizeModifier(context);
    return Container(
      constraints: BoxConstraints(
        maxWidth: typographySizeModifier.getDisplayWidthMaxSize(size),
      ),
      child: textWidget,
    );
  }
}
