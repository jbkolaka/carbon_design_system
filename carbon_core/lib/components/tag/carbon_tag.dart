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

/// {@category Tag}
library;

import 'package:material_ui/material_ui.dart';
import 'package:carbon_global_raw_tokens/color_raw_tokens.dart';
import 'package:flutter_svg/svg.dart';
import 'package:carbon_core/components/common/carbon_icon_status.dart';
import 'package:carbon_core/components/tag/internal/carbon_tag_border_modifier.dart';
import 'package:carbon_core/components/tag/internal/carbon_tag_size_modifier.dart';
import 'package:carbon_core/components/tag/internal/carbon_tag_status_modifier.dart';
import 'package:carbon_core/components/tag/internal/carbon_tag_text_style_modifier.dart';
import 'package:carbon_core/components/skeleton/internal/carbon_skeleton_layout.dart';
import 'package:carbon_core/components/utilities/app_assets.dart';
import 'package:carbon_core/l10n/gen/carbon_localizations.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

///The [CarbonTagLayout] defines the layout of the tag’s content.
///
/// This enum controls whether the tag displays text, an icon, a bullet or loader
enum CarbonTagLayout { textOnly, textAndBullet, textAndIcon }

/// The [CarbonTagSize] defines the tag's visual size.
enum CarbonTagSize { defaultSize, small }

/// The [CarbonTagAppearance] enum defines the visual importance of the tag within the UI.
enum CarbonTagAppearance { emphasized, muted }

///
/// [Carbon Tag Design Guidelines](https://r.orange.fr/r/S-carbon-doc-tag)
///
/// **Reference design version : 1.5.0**
///
/// Tag is a UI element that allows to display short info like a label, keyword, or category. Tag helps users quickly find, group, or understand content.
///
/// Tags are highly configurable and can be styled with different statuses,
/// appearances, and layouts to convey specific meanings and fit various visual
/// contexts.
///
/// This widget provides three distinct types of tags, each created using a
/// specific named constructor:
///
/// *   `CarbonTag.text`: A simple tag displaying only text.
/// *   `CarbonTag.bullet`: A tag that includes a bullet point next to the text.
/// *   `CarbonTag.icon`: A tag that displays an icon next to the text.
///
/// Icon selection is driven by `status` (`CarbonIconStatus`):
/// - Functional statuses (`Positive`, `Info`, `Warning`, `Negative`) provide fixed icons.
/// - Contextual statuses (`Neutral`, `Accent`) can carry a custom icon asset.
///
/// ---
/// ## Status model
///
/// - [Neutral] (optional custom icon)
/// - [Accent] (optional custom icon)
/// - [Positive] (fixed functional icon)
/// - [Info] (fixed functional icon)
/// - [Warning] (fixed functional icon)
/// - [Negative] (fixed functional icon)
///
/// This unifies:
/// - background color
/// - icon choice
/// - icon/text foreground color
///
/// ---
/// ## Parameters
///
/// - [status] : The recommended way to control the tag's appearance.
///     This object defines the status (e.g., `Positive`, `Negative`), the
///     visual `appearance` (`emphasized` or `muted`), and a custom `icon` for
///     `Neutral` and `Accent` statuses.
/// - [size] : The size of the tag, [CarbonTagSize] such as small or default, to fit various visual needs.
/// - [label] : A text to display inside the tag.
/// - [appearance]: The Tag appearance based on its [CarbonTagAppearance].
/// - [layout]: Defines the layout to be used for the tag [CarbonTagLayout].
/// - [enabled]: A boolean indicating whether the tag is enabled or disabled.
/// - [loading]: A circular progress indicator displayed in the input or tag area to indicate that tags are being loaded or processed.
/// - [roundedCorners]: Controls the shape of the tag. When true, the tag has rounded corners, providing a softer and more approachable look, suitable for most modern interfaces.
///     When false, the tag has sharp, square corners, providing a more formal, structured, or technical feel. Often used in a business context to label promotions, offers or important notices.
/// - [skeleton]: Whether to display a skeleton in place of the tag.
///
/// ### Usage Example
///
/// ```dart
/// // Simple tag
/// CarbonTag.text(
///   label: 'New Tag',
///   status: Accent(),
///   size: CarbonTagSize.small,
/// );
///
/// // Tag with a custom icon
/// CarbonTag.icon(
///   label: 'Custom',
///   status: Neutral(icon: 'assets/custom_icon.svg'),
/// );
///
/// // A Tag with "bullet" type.
/// CarbonTag.bullet(
///   label: 'Information',
///   status: Info(),
/// );
/// ```
class CarbonTag extends StatefulWidget {
  final String label;
  final bool enabled;
  final CarbonTagSize? size;
  final CarbonTagAppearance appearance;
  final CarbonTagLayout layout;
  final bool loading;
  final CarbonIconStatus status;
  final bool roundedCorners;
  final bool skeleton;

  const CarbonTag.text({
    super.key,
    required this.label,
    this.enabled = true,
    this.status = const Neutral(),
    this.appearance = CarbonTagAppearance.emphasized,
    this.size = CarbonTagSize.defaultSize,
    this.layout = CarbonTagLayout.textOnly,
    this.loading = false,
    this.roundedCorners = true,
    this.skeleton = false,
  });

  const CarbonTag.bullet({
    super.key,
    required this.label,
    this.enabled = true,
    required this.status,
    this.appearance = CarbonTagAppearance.emphasized,
    this.size = CarbonTagSize.defaultSize,
    this.layout = CarbonTagLayout.textAndBullet,
    this.loading = false,
    this.roundedCorners = true,
    this.skeleton = false,
  });

  const CarbonTag.icon({
    super.key,
    required this.label,
    this.enabled = true,
    required this.status,
    this.appearance = CarbonTagAppearance.emphasized,
    this.size = CarbonTagSize.defaultSize,
    this.layout = CarbonTagLayout.textAndIcon,
    this.loading = false,
    this.roundedCorners = true,
    this.skeleton = false,
  });

  @override
  State<CarbonTag> createState() => _CarbonTagState();
}

class _CarbonTagState extends State<CarbonTag> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final tagStatusModifier = CarbonTagStatusModifier(context);
    final tagSizeModifier = CarbonTagSizeModifier(context);
    final tagStyleModifier = CarbonTagStyleModifier(context);
    final l10n = CarbonLocalizations.of(context);

    return CarbonSkeletonLayout(
      visible: widget.skeleton,
      hasSecurityMargin: false,
      shape: RoundedRectangleBorder(
        borderRadius: CarbonTagControlBorderModifier.getBorderRadius(
          context,
          widget.roundedCorners,
        ),
      ),
      content: (context) => Semantics(
        label: widget.loading
            ? "${l10n?.core_common_loading_a11y}, ${widget.label}"
            : widget.label,
        enabled: widget.enabled,
        child: Material(
          color: ColorRawTokens.transparent,
          child: ExcludeSemantics(
            child: _buildTag(
              context,
              tagStatusModifier,
              tagSizeModifier,
              tagStyleModifier,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTag(
    BuildContext context,
    CarbonTagStatusModifier tagStatusModifier,
    CarbonTagSizeModifier tagSizeModifier,
    tagStyleModifier,
  ) {
    if (widget.loading) {
      return _buildTagTextAndLoader(
        context,
        tagStatusModifier,
        tagSizeModifier,
        tagStyleModifier,
      );
    }

    return switch (widget.layout) {
      CarbonTagLayout.textOnly => _buildTagTextOnly(
        context,
        tagStatusModifier,
        tagSizeModifier,
        tagStyleModifier,
      ),
      CarbonTagLayout.textAndBullet => _buildTagTextAndBullet(
        context,
        tagStatusModifier,
        tagSizeModifier,
        tagStyleModifier,
      ),
      CarbonTagLayout.textAndIcon => _buildTagTextAndIcon(
        context,
        tagStatusModifier,
        tagSizeModifier,
        tagStyleModifier,
      ),
    };
  }

  Widget _buildIcon(
    BuildContext context,
    CarbonIconStatus? status,
    CarbonTagAppearance hierarchy,
    bool isEnabled,
  ) {
    final statusModifier = CarbonTagStatusModifier(context);

    //get the asset name from status for neutral and accent status (icon defined by user)
    final assetIconName = statusModifier.getAssetsName(status);
    final icon = statusModifier.getStatusIcon(status);

    if (hierarchy == CarbonTagAppearance.muted && status is Warning) {
      final iconTokens = CarbonTheme.of(context).componentsTokens(context).icon;

      return Stack(
        alignment: Alignment.center,
        children: [
          // Background shape
          SizedBox.expand(
            child: SvgPicture.asset(
              excludeFromSemantics: true,
              fit: BoxFit.contain,
              AppAssets.icons.componentAlertWarningExternalShape,
              colorFilter: ColorFilter.mode(
                iconTokens.colorContentStatusWarningExternalShape,
                BlendMode.srcIn,
              ),
              package: CarbonTheme.of(context).packageName,
            ),
          ),
          // Foreground shape
          SizedBox.expand(
            child: SvgPicture.asset(
              excludeFromSemantics: true,
              fit: BoxFit.contain,
              AppAssets.icons.componentAlertWarningInternalShape,
              colorFilter: ColorFilter.mode(
                iconTokens.colorContentStatusWarningInternalShape,
                BlendMode.srcIn,
              ),
              package: CarbonTheme.of(context).packageName,
            ),
          ),
        ],
      );
    }
    final isTinted = widget.status.isTinted;

    return SvgPicture.asset(
      excludeFromSemantics: true,
      matchTextDirection: status?.nonFunctionalIcon != null ? true : false,
      icon ?? assetIconName ?? "",
      package: icon != null ? CarbonTheme.of(context).packageName : null,
      fit: BoxFit.contain,
      colorFilter: status?.nonFunctionalIcon != null && !isTinted
          ? null
          : ColorFilter.mode(
              statusModifier.getStatusIconColor(status, hierarchy, isEnabled),
              BlendMode.srcIn,
            ),
    );
  }

  Widget _buildTagTextAndLoader(
    BuildContext context,
    CarbonTagStatusModifier tagStatusModifier,
    CarbonTagSizeModifier tagSizeModifier,
    CarbonTagStyleModifier tagStyleModifier,
  ) {
    final minWidthAndHeight = tagSizeModifier.getMinWidthAndHeight(widget.size);
    final widthAndHeightAssetsContainer = tagSizeModifier.getAssetsSize(
      widget.size,
    );
    return Container(
      decoration: BoxDecoration(
        borderRadius: CarbonTagControlBorderModifier.getBorderRadius(
          context,
          widget.roundedCorners,
        ),
        color: CarbonTheme.of(context).colorScheme(context).surfaceSecondary,
      ),
      constraints: BoxConstraints(
        minHeight: minWidthAndHeight[CarbonTagDimensions.height.name] ?? 0.0,
        minWidth: minWidthAndHeight[CarbonTagDimensions.width.name] ?? 0.0,
      ),
      padding: tagSizeModifier.getPadding(widget.size, true),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: MediaQuery.textScalerOf(context).scale(
              widthAndHeightAssetsContainer[CarbonTagDimensions.width.name] ??
                  0.0,
            ),
            height: MediaQuery.textScalerOf(context).scale(
              widthAndHeightAssetsContainer[CarbonTagDimensions.height.name] ??
                  0.0,
            ),
            child: Semantics(
              child: CircularProgressIndicator(
                padding: tagSizeModifier.getLoadingAssetsPadding(widget.size),
                color: CarbonTheme.of(context)
                    .colorScheme(context)
                    .contentDefault,
                strokeWidth: MediaQuery.textScalerOf(context).scale(
                  CarbonTheme.of(context)
                      .spaceScheme(context)
                      .scaledThreeExtraSmall,
                ),
              ),
            ),
          ),
          SizedBox(width: tagSizeModifier.getSizeColumnGap(widget.size)),
          Flexible(
            child: Text(
              widget.label,
              textAlign: TextAlign.center,
              style: tagStyleModifier.buildTagTextStyle(
                appearance: widget.appearance,
                status: widget.status,
                size: widget.size ?? CarbonTagSize.defaultSize,
                isLoading: widget.loading,
                isEnabled: widget.enabled,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTagTextAndIcon(
    BuildContext context,
    CarbonTagStatusModifier tagStatusModifier,
    CarbonTagSizeModifier tagSizeModifier,
    CarbonTagStyleModifier tagStyleModifier,
  ) {
    final minWidthAndHeight = tagSizeModifier.getMinWidthAndHeight(widget.size);
    final widthAndHeightAssetsContainer = tagSizeModifier.getAssetsSize(
      widget.size,
    );

    return Container(
      decoration: BoxDecoration(
        borderRadius: CarbonTagControlBorderModifier.getBorderRadius(
          context,
          widget.roundedCorners,
        ),
        color: tagStatusModifier.getStatusColor(
          widget.status,
          widget.appearance,
          widget.enabled,
        ),
      ),
      constraints: BoxConstraints(
        minHeight: minWidthAndHeight[CarbonTagDimensions.height.name] ?? 0.0,
        minWidth: minWidthAndHeight[CarbonTagDimensions.width.name] ?? 0.0,
      ),
      padding: tagSizeModifier.getPadding(widget.size, true),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: tagSizeModifier.getAssetsPadding(
              widget.size,
              CarbonTagLayout.textAndIcon,
            ),
            width: MediaQuery.textScalerOf(context).scale(
              widthAndHeightAssetsContainer[CarbonTagDimensions.width.name] ??
                  00,
            ),
            height: MediaQuery.textScalerOf(context).scale(
              widthAndHeightAssetsContainer[CarbonTagDimensions.height.name] ??
                  00,
            ),
            child: Container(
              color:
                  widget.status.getBackgroundColor ??
                  ColorRawTokens.transparent,
              child: _buildIcon(
                context,
                widget.status,
                widget.appearance,
                widget.enabled,
              ),
            ),
          ),
          SizedBox(width: tagSizeModifier.getSizeColumnGap(widget.size)),
          Flexible(
            child: Text(
              widget.label,
              textAlign: TextAlign.center,
              style: tagStyleModifier.buildTagTextStyle(
                appearance: widget.appearance,
                status: widget.status,
                size: widget.size,
                isEnabled: widget.enabled,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTagTextAndBullet(
    BuildContext context,
    CarbonTagStatusModifier tagStatusModifier,
    CarbonTagSizeModifier tagSizeModifier,
    CarbonTagStyleModifier tagStyleModifier,
  ) {
    final tagToken = CarbonTheme.of(context).componentsTokens(context).tag;
    final minWidthAndHeight = tagSizeModifier.getMinWidthAndHeight(widget.size);
    final widthAndHeightAssetsContainer = tagSizeModifier.getAssetsSize(
      widget.size,
    );

    return Container(
      decoration: BoxDecoration(
        borderRadius: CarbonTagControlBorderModifier.getBorderRadius(
          context,
          widget.roundedCorners,
        ),
        color: tagStatusModifier.getStatusColor(
          widget.status,
          widget.appearance,
          widget.enabled,
        ),
      ),
      constraints: BoxConstraints(
        minHeight: minWidthAndHeight[CarbonTagDimensions.height.name] ?? 0.0,
        minWidth: minWidthAndHeight[CarbonTagDimensions.width.name] ?? 0.0,
      ),
      padding: tagSizeModifier.getPadding(widget.size, true),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: tagSizeModifier.getAssetsPadding(
              widget.size,
              CarbonTagLayout.textAndBullet,
            ),
            width: MediaQuery.textScalerOf(context).scale(
              widthAndHeightAssetsContainer[CarbonTagDimensions.width.name] ??
                  0,
            ),
            height: MediaQuery.textScalerOf(context).scale(
              widthAndHeightAssetsContainer[CarbonTagDimensions.height.name] ??
                  0,
            ),
            child: Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: tagStatusModifier.getStatusIconColor(
                  widget.status,
                  widget.appearance,
                  widget.enabled,
                ),
                shape: BoxShape.circle,
              ),
            ),
          ),
          SizedBox(
            width: widget.size == CarbonTagSize.small
                ? tagToken.spaceColumnGapSmall
                : tagToken.spaceColumnGapDefault,
          ),
          Flexible(
            child: Text(
              widget.label,
              textAlign: TextAlign.center,
              style: tagStyleModifier.buildTagTextStyle(
                appearance: widget.appearance,
                status: widget.status,
                size: widget.size,
                isEnabled: widget.enabled,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTagTextOnly(
    BuildContext context,
    CarbonTagStatusModifier tagStatusModifier,
    CarbonTagSizeModifier tagSizeModifier,
    CarbonTagStyleModifier tagStyleModifier,
  ) {
    final minWidthAndHeight = tagSizeModifier.getMinWidthAndHeight(widget.size);
    return Semantics(
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: CarbonTagControlBorderModifier.getBorderRadius(
              context,
              widget.roundedCorners,
            ),
            child: Container(
              constraints: BoxConstraints(
                minHeight:
                    minWidthAndHeight[CarbonTagDimensions.height.name] ?? 0.0,
                minWidth:
                    minWidthAndHeight[CarbonTagDimensions.width.name] ?? 0.0,
              ),
              color: tagStatusModifier.getStatusColor(
                widget.status,
                widget.appearance,
                widget.enabled,
              ),
              padding: tagSizeModifier.getPadding(widget.size, false),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Flexible(
                    child: Text(
                      widget.label,
                      textAlign: TextAlign.center,
                      style: tagStyleModifier.buildTagTextStyle(
                        appearance: widget.appearance,
                        status: widget.status,
                        size: widget.size,
                        isEnabled: widget.enabled,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
