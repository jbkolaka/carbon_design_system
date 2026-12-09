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

/// The available sizes for [CarbonLabelText].
enum CarbonLabelTextSize { xLarge, large, medium, small }

///
/// [Carbon Label Design Guidelines](https://r.orange.fr/r/S-carbon-doc-typography-label)
///
/// **Reference design version : 1.0.0**
///
/// Label styles are intended for compact interface elements such as buttons, form fields, badges, and other small components.
/// Unlike other typography categories, they are not responsive and maintain a fixed size across all breakpoints. This ensures visual consistency and
/// predictable behavior within space-constrained UI elements. Labels should be preferred whenever content is displayed within small components.
///
/// ```dart
/// CarbonLabelText(
///   text: 'Submit',
///   size: CarbonLabelTextSize.medium,
///   weight: CarbonTextWeight.strong,
/// )
/// ```
///
/// A color override can be provided when the default theme color is not suitable, for example when
/// the text is displayed on a colored surface:
///
/// ```dart
/// CarbonLabelText(
///   text: 'Submit',
///   size: CarbonLabelTextSize.medium,
///   colorBuilder: (context) =>
///       CarbonTheme.of(context).colorScheme(context).contentDefault,
/// )
/// ```
///
/// Multiple colors can be used simultaneously within the same text.
///
/// This widget also accepts lightweight rich text: `**bold**`, `~~line through~~` and
/// `[link](https://example.com)` are supported directly in [text], and a `.rich` constructor
/// ([CarbonLabelText.rich]) is exposed to color only part of the text. Build the `.rich`
/// constructor's `text` argument with [buildCarbonAnnotatedText].
///
/// The user must ensure that the contrast between the colors used meets current accessibility standards
/// and that the colors align with the brand’s and its entity’s visual identity.
///
/// ```dart
/// CarbonLabelText.rich(
///   text: buildCarbonAnnotatedText((builder) {
///     builder.append('Submit ');
///     builder.withColor((context) => color, () => builder.append('now'));
///   }),
/// )
/// ```
///
/// Use [onLinkTap] to handle taps on markdown-style links (`[label](url)`) embedded in [text]:
///
/// ```dart
/// CarbonLabelText(
///   text: 'See [terms and conditions](https://example.com/terms)',
///   size: CarbonLabelTextSize.medium,
///   onLinkTap: (url) {
///     // Open the URL, e.g. via url_launcher.
///   },
/// )
/// ```
class CarbonLabelText extends StatelessWidget {
  /// The text to display. Empty when built via [CarbonLabelText.rich].
  final String text;

  /// Resolves the base color using this label's context on each build.
  ///
  /// The caller supplies the color selection logic. If absent or returning null,
  /// the theme's `contentDefault` color is used. Annotated segment colors take
  /// priority.
  /// Use this callback for theme color tokens, resolving them inside the
  /// callback rather than capturing a color from an ancestor's context.
  ///
  /// ```dart
  /// CarbonLabelText(
  ///   text: 'Saved',
  ///   colorBuilder: (context) =>
  ///       CarbonTheme.of(context).colorScheme(context).contentStatusPositive,
  /// )
  /// ```
  final Color? Function(BuildContext context)? colorBuilder;

  /// The size of the label text, see [CarbonLabelTextSize]. Defaults to [CarbonLabelTextSize.medium].
  final CarbonLabelTextSize size;

  /// The emphasis level of the label text, see [CarbonTextWeight].
  /// Defaults to [CarbonTextWeight.defaultWeight].
  final CarbonTextWeight weight;

  /// An optional maximum number of lines for the text to span, wrapping if necessary.
  /// If the text exceeds the given number of lines, it will be truncated according to [overflow] and [softWrap].
  final int? maxLines;

  /// Alignment of the text within the lines of the paragraph. See [TextAlign].
  final TextAlign? textAlign;

  /// How visual overflow should be handled.
  final TextOverflow? overflow;

  /// Whether the text should break at soft line breaks. If false, the glyphs in the
  /// text will be positioned as if there was unlimited horizontal space. If [softWrap] is false,
  /// [overflow] and [TextAlign] may have unexpected effects.
  final bool? softWrap;

  /// When set (via [CarbonLabelText.rich]), builds the content from these annotated spans instead of the plain [text].
  final CarbonAnnotatedText? _annotatedText;

  /// Callback invoked when a `[link](url)` inside [text] or the annotated text is tapped.
  final void Function(String url)? onLinkTap;

  /// Creates an [CarbonLabelText].
  const CarbonLabelText({
    super.key,
    required this.text,
    this.colorBuilder,
    this.size = CarbonLabelTextSize.medium,
    this.weight = CarbonTextWeight.defaultWeight,
    this.maxLines,
    this.textAlign,
    this.overflow,
    this.softWrap,
  }) : _annotatedText = null,
       onLinkTap = null;

  /// Creates an [CarbonLabelText] whose content is composed of multiple spans, some of which can be
  /// colored independently of the others. Build [text] with [buildCarbonAnnotatedText] to color part
  /// of the text, e.g. to highlight a word or phrase.
  const CarbonLabelText.rich({
    super.key,
    required CarbonAnnotatedText text,
    this.colorBuilder,
    this.size = CarbonLabelTextSize.medium,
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
          case CarbonLabelTextSize.xLarge:
            return typography.typeLabelDefaultXLarge(context);
          case CarbonLabelTextSize.large:
            return typography.typeLabelDefaultLarge(context);
          case CarbonLabelTextSize.medium:
            return typography.typeLabelDefaultMedium(context);
          case CarbonLabelTextSize.small:
            return typography.typeLabelDefaultSmall(context);
        }
      case CarbonTextWeight.moderate:
        switch (size) {
          case CarbonLabelTextSize.xLarge:
            return typography.typeLabelModerateXLarge(context);
          case CarbonLabelTextSize.large:
            return typography.typeLabelModerateLarge(context);
          case CarbonLabelTextSize.medium:
            return typography.typeLabelModerateMedium(context);
          case CarbonLabelTextSize.small:
            return typography.typeLabelModerateSmall(context);
        }
      case CarbonTextWeight.strong:
        switch (size) {
          case CarbonLabelTextSize.xLarge:
            return typography.typeLabelStrongXLarge(context);
          case CarbonLabelTextSize.large:
            return typography.typeLabelStrongLarge(context);
          case CarbonLabelTextSize.medium:
            return typography.typeLabelStrongMedium(context);
          case CarbonLabelTextSize.small:
            return typography.typeLabelStrongSmall(context);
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
        maxWidth: typographySizeModifier.getLabelWidthMaxSize(size),
      ),
      child: textWidget,
    );
  }
}
