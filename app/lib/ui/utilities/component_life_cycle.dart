// Software Name: OUDS Flutter
// SPDX-FileCopyrightText: Copyright (c) Orange SA
// SPDX-License-Identifier: MIT

import 'package:material_ui/material_ui.dart';
import 'package:carbon_core/components/alert/carbon_inline_alert.dart';
import 'package:carbon_core/components/common/carbon_icon_status.dart';
import 'package:carbon_core/components/tag/carbon_tag.dart';
import 'package:carbon_flutter_demo/l10n/app_localizations.dart';
import 'package:carbon_theme_contract/carbon_component_version.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

/// Identifies a component family whose design lifecycle is tracked.
enum ComponentType {
  /// Alert message and inline alert components.
  alert,

  /// Standard, count, and icon badges.
  badge,

  /// Bottom sheet components.
  bottomSheet,

  /// Navigation bar component.
  navigationBar,

  /// Button and navigation button components.
  button,

  /// Checkbox component.
  checkbox,

  /// Filter and suggestion chips.
  chip,

  /// Divider component.
  divider,

  /// Link component.
  link,

  /// List item and card item components.
  listItem,

  /// Password input component.
  passwordInput,

  /// Phone number input component.
  phoneNumberInput,

  /// PIN code input component.
  pinCodeInput,

  /// Circular and linear progress indicators.
  progressIndicator,

  /// Radio button component.
  radioButton,

  /// Skeleton loading component.
  skeleton,

  /// Switch button component.
  switchButton,

  /// Tag and input tag components.
  tag,

  /// Text input component.
  textInput,

  /// Top app bar component.
  topAppBar,

  /// Body, code, display, heading, and label typography components.
  typography,
}

/// Lifecycle maturity derived from a component's design version.
enum ComponentLifeCycleStatus {
  /// The design version is `0.0.0`.
  draft,

  /// The design version has a zero major number but is not `0.0.0`.
  wip,

  /// The design version has a non-zero major number.
  production,
}

/// Resolves component lifecycle status and builds its related demo UI.
///
/// Lifecycle is derived from the design version of every variant in a
/// [ComponentType]. When variants have different maturities, the least mature
/// status is used.
///
/// For example, wrap a demo screen to make its lifecycle alert available to
/// descendant widgets:
///
/// ```dart
/// ComponentLifeCycle.demoScreen(
///   ComponentType.button,
///   const ButtonDemoScreen(),
/// )
/// ```
class ComponentLifeCycle {
  const ComponentLifeCycle._();

  /// Associates [screen] with [type] for lifecycle-aware descendant widgets.
  ///
  /// A descendant can use [demoAlert] to show the appropriate lifecycle alert.
  static Widget demoScreen(ComponentType type, Widget screen) {
    return _ComponentLifeCycleScope(type: type, child: screen);
  }

  /// Returns the lifecycle alert for the nearest [demoScreen] scope.
  ///
  /// Returns `null` when the [context] is not below a lifecycle scope or when
  /// the scoped component is in production.
  static Widget? demoAlert(BuildContext context) {
    final scope = context
        .dependOnInheritedWidgetOfExactType<_ComponentLifeCycleScope>();
    return scope == null ? null : alert(context, scope.type);
  }

  /// Returns the least mature status among the design versions for [type].
  static ComponentLifeCycleStatus status(ComponentType type) {
    final versions = switch (type) {
      ComponentType.alert => [
        CarbonComponentVersion.alertMessage,
        CarbonComponentVersion.inlineAlert,
      ],
      ComponentType.badge => [
        CarbonComponentVersion.badge,
        CarbonComponentVersion.badgeCount,
        CarbonComponentVersion.badgeIcon,
      ],
      ComponentType.bottomSheet => [CarbonComponentVersion.bottomSheet],
      ComponentType.navigationBar => [CarbonComponentVersion.navigationBar],
      ComponentType.button => [
        CarbonComponentVersion.button,
        CarbonComponentVersion.navigationButton,
      ],
      ComponentType.checkbox => [CarbonComponentVersion.checkbox],
      ComponentType.chip => [
        CarbonComponentVersion.filterChip,
        CarbonComponentVersion.suggestionChip,
      ],
      ComponentType.divider => [CarbonComponentVersion.divider],
      ComponentType.link => [CarbonComponentVersion.link],
      ComponentType.listItem => [
        CarbonComponentVersion.staticListItem,
        CarbonComponentVersion.navigationListItem,
        CarbonComponentVersion.staticCardItem,
        CarbonComponentVersion.navigationCardItem,
      ],
      ComponentType.passwordInput => [CarbonComponentVersion.passwordInput],
      ComponentType.phoneNumberInput => [
        CarbonComponentVersion.phoneNumberInput,
      ],
      ComponentType.pinCodeInput => [CarbonComponentVersion.pinCodeInput],
      ComponentType.progressIndicator => [
        CarbonComponentVersion.circularProgressIndicator,
        CarbonComponentVersion.linearProgressIndicator,
      ],
      ComponentType.radioButton => [CarbonComponentVersion.radioButton],
      ComponentType.skeleton => [CarbonComponentVersion.skeleton],
      ComponentType.switchButton => [CarbonComponentVersion.switchButton],
      ComponentType.tag => [
        CarbonComponentVersion.tag,
        CarbonComponentVersion.inputTag,
      ],
      ComponentType.textInput => [CarbonComponentVersion.textInput],
      ComponentType.topAppBar => [CarbonComponentVersion.appBar],
      ComponentType.typography => [
        CarbonComponentVersion.typographyBody,
        CarbonComponentVersion.typographyCode,
        CarbonComponentVersion.typographyDisplay,
        CarbonComponentVersion.typographyHeading,
        CarbonComponentVersion.typographyLabel,
      ],
    };
    return fromVersions(versions);
  }

  /// Converts a semantic design [version] into its lifecycle status.
  ///
  /// The version must use `major.minor.patch` numeric notation. `0.0.0` is
  /// draft, other `0.x.y` versions are work in progress, and versions with a
  /// non-zero major number are production.
  ///
  /// Throws [FormatException] if [version] is not a valid semantic version.
  static ComponentLifeCycleStatus fromVersion(String version) {
    final match = RegExp(r'^(0|[1-9]\d*)\.(0|[1-9]\d*)\.(0|[1-9]\d*)$')
        .firstMatch(version);
    if (match == null) {
      throw FormatException('Invalid component design version', version);
    }
    if (version == '0.0.0') return ComponentLifeCycleStatus.draft;
    if (match[1] == '0') return ComponentLifeCycleStatus.wip;
    return ComponentLifeCycleStatus.production;
  }

  /// Returns the least mature status among [versions].
  ///
  /// Throws [ArgumentError] when [versions] is empty, and [FormatException]
  /// when any version is invalid.
  static ComponentLifeCycleStatus fromVersions(List<String> versions) {
    if (versions.isEmpty) {
      throw ArgumentError.value(versions, 'versions', 'Must not be empty');
    }
    final maturities = versions.map(fromVersion).toList();
    if (maturities.contains(ComponentLifeCycleStatus.draft)) {
      return ComponentLifeCycleStatus.draft;
    }
    if (maturities.contains(ComponentLifeCycleStatus.wip)) {
      return ComponentLifeCycleStatus.wip;
    }
    return ComponentLifeCycleStatus.production;
  }

  /// Builds a lifecycle tag for [type], or returns `null` in production.
  static Widget? tag(BuildContext context, ComponentType type) {
    return switch (status(type)) {
      ComponentLifeCycleStatus.draft => CarbonTag.text(
        label: context.l10n.app_components_maturity_draft_label,
        status: const Info(),
      ),
      ComponentLifeCycleStatus.wip => CarbonTag.text(
        label: context.l10n.app_components_maturity_wip_label,
        status: const Info(),
        appearance: CarbonTagAppearance.muted,
      ),
      ComponentLifeCycleStatus.production => null,
    };
  }

  /// Builds a lifecycle alert for [type], or returns `null` in production.
  static Widget? alert(BuildContext context, ComponentType type) {
    final lifeCycleStatus = status(type);
    if (lifeCycleStatus == ComponentLifeCycleStatus.production) return null;

    final inset = CarbonTheme.of(context).spaceScheme(context).insetMedium;
    return Padding(
      padding: EdgeInsetsDirectional.only(start: inset, end: inset, top: inset),
      child: CarbonInlineAlert(
        status: const Info(),
        label: lifeCycleStatus == ComponentLifeCycleStatus.draft
            ? context.l10n.app_components_maturity_draft_description
            : context.l10n.app_components_maturity_wip_description,
      ),
    );
  }
}

class _ComponentLifeCycleScope extends InheritedWidget {
  const _ComponentLifeCycleScope({required this.type, required super.child});

  final ComponentType type;

  @override
  bool updateShouldNotify(_ComponentLifeCycleScope oldWidget) =>
      type != oldWidget.type;
}
