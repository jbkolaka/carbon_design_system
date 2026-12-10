/*
 * // Software Name: Carbon Design System Flutter
 * // SPDX-FileCopyrightText: Copyright (c) IBM Corp.
 * // SPDX-License-Identifier: Apache-2.0
 * //
 * // This software is distributed under the Apache-2.0 license,
 * // the text of which is available at https://www.apache.org/licenses/LICENSE-2.0
 * // or see the "LICENSE" file for more details.
 * //
 * // Software description: Flutter library of reusable graphical components
 * //
 */
/// {@category Alert}
library;

import 'package:material_ui/material_ui.dart';
import 'package:carbon_core/components/alert/internal/carbon_alert_status_modifier.dart';
import 'package:carbon_core/components/common/carbon_icon_status.dart';
import 'package:carbon_core/components/skeleton/internal/carbon_skeleton_layout.dart';
import 'package:carbon_core/l10n/gen/carbon_localizations.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

/// [Carbon Inline Alert design guidelines](https://r.orange.fr/r/S-carbon-doc-inline-alert)
///
/// **Reference design version : 1.0.0**
///
/// Inline alert is a lightweight UI element, placed in the content flow, that displays information, system feedback, status changes throughout short, prominent,
/// persistent and non-actionable communication. Inline alert includes functional icon and semantic colour, and does not include a close button and/or action
/// link. Inline alert does not disappear and remains visible.
///
///
/// ## Parameters :
/// - [label]: Label displayed in the inline alert. Main message that should be short, clear, and readable at a glance.
/// - [status]:  The status of the inline alert. its icon color are based on this status.
///  There are two types of statuses:
///   - Non-functional statuses [Neutral] or [Accent] used for informational or decorative alert messages. They
/// provide context or highlight content without implying a specific state, system event, or user action. These alerts are not tied to UX patterns such as
/// success, error, or warning, and may use contextual or brand-related icons to enhance recognition or storytelling.
///   - Functional statuses communicate specific system statuses, results, or user feedback: [Positive], [Warning],
/// [Negative], [Info].
/// Each variant conveys a clear semantic meaning and must always be paired with its dedicated functional icon to ensure clarity and accessibility.
/// Use functional alerts to inform user about state changes, confirmations, or issues that are directly connected to system logic or user actions. These
/// messages carry functional meaning and help guide user response or acknowledgment.
/// - [skeleton]: Whether to display a skeleton in place of the inline alert.
///
class CarbonInlineAlert extends StatefulWidget {
  /// Creates an CarbonInlineAlert.
  const CarbonInlineAlert({
    super.key,
    required this.label,
    this.status = const Neutral(),
    this.skeleton = false,
  });

  /// The main message displayed in the alert.
  final String label;

  /// The status of the alert, which determines its background color and icon.
  final CarbonIconStatus status;

  /// Whether to display the inline alert's skeleton.
  final bool skeleton;

  @override
  State<CarbonInlineAlert> createState() => _CarbonInlineAlertState();
}

class _CarbonInlineAlertState extends State<CarbonInlineAlert> {
  @override
  Widget build(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final alertTokens = theme.componentsTokens(context).alert;
    final alertStatusModifier = CarbonAlertStatusModifier(context);

    return CarbonSkeletonLayout(
      visible: widget.skeleton,
      hasSecurityMargin: true,
      content: (context) => Semantics(
        label: widget.status is Warning
            ? CarbonLocalizations.of(context)?.core_common_warning_a11y
            : widget.status is Negative
            ? CarbonLocalizations.of(context)?.core_common_error_a11y
            : widget.status is Info
            ? CarbonLocalizations.of(context)?.core_common_info_a11y
            : null,
        container: true,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: alertTokens.spaceColumnGap,
          children: [
            Container(
              color: widget.status.getBackgroundColor,
              child: alertStatusModifier.buildStatusIcon(
                context,
                widget.status,
                null,
              ),
            ),
            Expanded(
              child: Container(
                constraints: BoxConstraints(
                  maxWidth: theme.sizeScheme(context).maxWidthLabelLarge,
                ),
                child: Text(
                  widget.label,
                  style: theme.typographyTokens
                      .typeLabelModerateLarge(context)
                      .copyWith(
                        color: alertStatusModifier.getInlineAlertTextColor(
                          widget.status,
                        ),
                      ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
