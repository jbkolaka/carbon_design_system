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

/// The available sizes for [CarbonBodyText].
enum CarbonBodyTextSize { large, medium, small }

///
/// [Carbon Body Design Guidelines](https://r.orange.fr/r/S-carbon-doc-typography-body)
///
/// **Reference design version : 1.0.0**
///
/// Body styles are designed for everyday text content such as paragraphs, descriptions, and informational messages. They prioritize readability and provide
/// a comfortable reading experience across all screen sizes. Multiple size options allow content importance to be expressed while maintaining consistency.
/// Their typography automatically scales across breakpoints to support responsive layouts.
///
/// ```dart
/// CarbonBodyText(
///   text: 'Body copy',
///   size: CarbonBodyTextSize.medium
///   )
/// ```
///
/// A color override can be provided when the default theme color is not suitable, for example when
/// the text is displayed on a colored surface:
///
/// ```dart
/// CarbonBodyText(
///   text: 'Body',
///   size: CarbonBodyTextSize.medium,
///   colorBuilder: (context) =>
///       CarbonTheme.of(context).colorScheme(context).contentDefault,
/// )
/// ```
///
/// Multiple colors can be used simultaneously within the same text.
///
/// This widget also accepts lightweight rich text: `**bold**`, `~~line through~~` and
/// `[link](https://example.com)` are supported directly in [text], and a `.rich` constructor
/// ([CarbonBodyText.rich]) is exposed to color only part of the text. Build the `.rich`
/// constructor's `text` argument with [buildCarbonAnnotatedText].
///
/// The user must ensure that the contrast between the colors used meets current accessibility standards
/// and that the colors align with the brand’s and its entity’s visual identity.
///
///
/// ```dart
/// CarbonBodyText.rich(
///   text: buildCarbonAnnotatedText((builder) {
///     builder.append('Body with ');
///     builder.withColor((context) => color, () => builder.append('colored text'));
///   }),
/// )
/// ```
///
/// Use [onLinkTap] to handle taps on markdown-style links (`[label](url)`) embedded in [text]:
///
/// ```dart
/// CarbonBodyText(
///   text: 'Read our [privacy policy](https://example.com/privacy) for more details.',
///   onLinkTap: (url) {
///     // Open the URL, e.g. via url_launcher.
///   },
/// )
/// ```
class CarbonBodyText extends StatelessWidget {
  /// The text to display. Empty when built via [CarbonBodyText.rich].
  final String text;

  /// Resolves the base color with this widget's context on each build.
  ///
  /// Use this callback for theme color tokens instead of resolving them before
  /// constructing the widget. If absent or returning null, the theme's
  /// `contentDefault` color is used. Annotated segment colors take priority.
  ///
  /// ```dart
  /// CarbonBodyText(
  ///   text: 'Saved',
  ///   colorBuilder: (context) =>
  ///       CarbonTheme.of(context).colorScheme(context).contentStatusPositive,
  /// )
  /// ```
  final Color? Function(BuildContext context)? colorBuilder;

  /// The size of the body text, see [CarbonBodyTextSize]. Defaults to [CarbonBodyTextSize.medium].
  final CarbonBodyTextSize size;

  /// The emphasis level of the body text, see [CarbonTextWeight].
  /// Defaults to [CarbonTextWeight.defaultWeight].
  final CarbonTextWeight weight;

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

  /// When set (via [CarbonBodyText.rich]), builds the content from these annotated spans instead
  /// of the plain [text].
  final CarbonAnnotatedText? _annotatedText;

  /// Callback invoked when a `[link](url)` inside [text] or the annotated text is tapped.
  final void Function(String url)? onLinkTap;

  /// Creates an [CarbonBodyText].
  const CarbonBodyText({
    super.key,
    required this.text,
    this.colorBuilder,
    this.size = CarbonBodyTextSize.medium,
    this.weight = CarbonTextWeight.defaultWeight,
    this.maxLines,
    this.textAlign,
    this.overflow,
    this.softWrap,
  }) : _annotatedText = null,
       onLinkTap = null;

  /// Creates an [CarbonBodyText] whose content is composed of multiple spans, some of which can be
  /// colored independently of the others. Build [text] with [buildCarbonAnnotatedText] to color part
  /// of the text, e.g. to highlight a word or phrase.
  const CarbonBodyText.rich({
    super.key,
    required CarbonAnnotatedText text,
    this.colorBuilder,
    this.size = CarbonBodyTextSize.medium,
    this.weight = CarbonTextWeight.defaultWeight,
    this.onLinkTap,
    this.maxLines,
    this.textAlign,
    this.overflow,
    this.softWrap,
  }) : text = '',
       _annotatedText = text;

  /// Returns the [TextStyle] associated with [size] and [weight] in the active theme.
  @protected
  TextStyle textStyle(BuildContext context) {
    final typography = CarbonTheme.of(context).typographyTokens;
    switch (weight) {
      case CarbonTextWeight.defaultWeight:
        switch (size) {
          case CarbonBodyTextSize.large:
            return typography.typeBodyDefaultLarge(context);
          case CarbonBodyTextSize.medium:
            return typography.typeBodyDefaultMedium(context);
          case CarbonBodyTextSize.small:
            return typography.typeBodyDefaultSmall(context);
        }
      case CarbonTextWeight.moderate:
        switch (size) {
          case CarbonBodyTextSize.large:
            return typography.typeBodyModerateLarge(context);
          case CarbonBodyTextSize.medium:
            return typography.typeBodyModerateMedium(context);
          case CarbonBodyTextSize.small:
            return typography.typeBodyModerateSmall(context);
        }
      case CarbonTextWeight.strong:
        switch (size) {
          case CarbonBodyTextSize.large:
            return typography.typeBodyStrongLarge(context);
          case CarbonBodyTextSize.medium:
            return typography.typeBodyStrongMedium(context);
          case CarbonBodyTextSize.small:
            return typography.typeBodyStrongSmall(context);
        }
    }
  }

  @override
  Widget build(BuildContext context) {
    final style = textStyle(context);
    final definedColor =
        colorBuilder?.call(context) ??
        CarbonTheme.of(context).colorScheme(context).contentDefault;
    final annotatedText = _annotatedText;
    final List<InlineSpan> children;
    if (annotatedText != null) {
      children = annotatedText.resolveSpans(context).map((span) {
        final segmentColor = span.style?.color ?? definedColor;
        return MarkdownSpanBuilder.buildRichText(
          context,
          span.toPlainText(),
          baseStyle: style.copyWith(color: segmentColor),
          onLinkTap: onLinkTap,
        );
      }).toList();
    } else {
      children = [
        MarkdownSpanBuilder.buildRichText(
          context,
          text,
          baseStyle: style.copyWith(color: definedColor),
          onLinkTap: onLinkTap,
        ),
      ];
    }

    final textWidget = Text.rich(
      TextSpan(
        style: style.copyWith(color: definedColor),
        children: children,
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      softWrap: softWrap,
    );

    final typographySizeModifier = CarbonTypographySizeModifier(context);
    return Container(
      constraints: BoxConstraints(
        maxWidth: typographySizeModifier.getBodyWidthMaxSize(size),
      ),
      child: textWidget,
    );
  }
}
