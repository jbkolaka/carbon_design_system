/*
 * // Software Name: OUDS Flutter
 * // SPDX-FileCopyrightText: Copyright (c) Orange SA
 * // SPDX-License-Identifier: MIT
 * //
 * // This software is distributed under the MIT license,
 * // the text of which is available at https://opensource.org/license/MIT/
 * // or see the "LICENSE" file for more details.
 * //
 * // Software description: Flutter library of reusable graphical components
 * //
 */

import 'package:material_ui/material_ui.dart';
import 'package:carbon_core/components/alert/carbon_alert_message.dart';
import 'package:carbon_core/components/alert/carbon_inline_alert.dart';
import 'package:carbon_flutter_demo/ui/components/alert/alert_customization.dart';
import 'package:carbon_flutter_demo/ui/components/alert/alert_enum.dart';
import 'package:carbon_flutter_demo/ui/utilities/component/status_enum.dart';

/// A utility class to generate the code for an [CarbonAlertMessage] and [CarbonInlineAlert] based on customization settings.
class AlertCodeGenerator {
  /// Generates the Dart code for the [CarbonAlertMessage] widget.
  ///
  /// The generated code reflects the current state of the customization
  /// options provided by [AlertCustomization].
  static String updateAlertMessageCode(BuildContext context) {
    final customization = AlertCustomization.of(context)!;
    final buffer = StringBuffer();

    buffer.writeln('CarbonAlertMessage(');

    // label
    buffer.writeln("  label: '${customization.label}',");

    // description
    if (customization.description.isNotEmpty) {
      buffer.writeln("  description: '${customization.description}',");
    }

    // status
    final status = _getIconStatusCode(customization);
    if (status != null) {
      buffer.writeln('  status: $status,');
    }

    // bulletList
    final bullets = [
      customization.bulletTextOne,
      customization.bulletTextTwo,
      customization.bulletTextThree,
    ].where((bullet) => bullet.isNotEmpty).toList();

    if (customization.hasBulletList && bullets.isNotEmpty) {
      buffer.writeln('  bulletList: [');
      for (final bullet in bullets) {
        buffer.writeln("    '$bullet',");
      }
      buffer.writeln('  ],');
    }

    // actionLink
    if (customization.selectedActionLayout != ActionLayoutEnum.none &&
        customization.actionLink.isNotEmpty) {
      buffer.writeln('  actionLayout: CarbonAlertMessageActionLayout(');
      buffer.writeln("    text: '${customization.actionLink}',");
      buffer.writeln('    onClick: () {},');
      final layout =
          'CarbonAlertMessageActionLayoutEnum.${customization.selectedActionLayout.name}';
      buffer.writeln('    layout: $layout,');
      buffer.writeln('  ),');
    }

    // onClose
    if (customization.hasCloseButton) {
      buffer.writeln('  onClose: (){},');
    }
    final skeleton = _skeletonCode(customization);
    if (skeleton.isNotEmpty) {
      buffer.writeln('  $skeleton');
    }

    buffer.write(')');

    return buffer.toString();
  }

  /// Generates the Dart code for the [CarbonInlineAlert] widget.
  ///
  /// The generated code reflects the current state of the customization
  /// options provided by [AlertCustomization].
  static String updateInlineAlertCode(BuildContext context) {
    final customization = AlertCustomization.of(context)!;
    final buffer = StringBuffer();

    buffer.writeln('CarbonInlineAlert(');

    // label
    buffer.writeln("  label: '${customization.label}',");

    // status
    final status = _getIconStatusCode(customization);
    if (status != null) {
      buffer.writeln('  status: $status,');
    }
    final skeleton = _skeletonCode(customization);
    if (skeleton.isNotEmpty) {
      buffer.writeln('  $skeleton');
    }

    buffer.write(')');

    return buffer.toString();
  }

  /// Generates the code snippet for the `status` property.
  static String? _getIconStatusCode(AlertCustomizationState customization) {
    if (!customization.hasIconStatus) {
      return null;
    }

    switch (customization.selectedStatus) {
      case StatusEnum.accent:
        return "Accent(${customization.hasIconStatus ? 'icon: ${customization.isTinted ? 'AppAssets.icons.assistanceTipsAndTricks' : 'AppAssets.icons.icUntintedSquare'}, tinted: ${customization.isTinted}' : ''})";
      case StatusEnum.negative:
        return 'Negative()';
      case StatusEnum.warning:
        return 'Warning()';
      case StatusEnum.info:
        return 'Info()';
      case StatusEnum.positive:
        return 'Positive()';
      case StatusEnum.neutral:
        return "Neutral(${customization.hasIconStatus ? 'icon: ${customization.isTinted ? 'AppAssets.icons.assistanceTipsAndTricks' : 'AppAssets.icons.icUntintedSquare'} , tinted: ${customization.isTinted}' : ''})";
    }
  }

  /// Method to generate the skeleton code
  static String _skeletonCode(AlertCustomizationState customizationState) {
    return customizationState.hasSkeleton == true ? 'skeleton: true,' : '';
  }
}
