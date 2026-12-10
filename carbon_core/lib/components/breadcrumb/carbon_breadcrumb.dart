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

/// {@category Breadcrumb}
library;

import 'package:carbon_core/components/breadcrumb/carbon_breadcrumb_item.dart';
import 'package:carbon_core/components/overflow_menu/carbon_overflow_menu.dart';
import 'package:carbon_core/components/overflow_menu/carbon_overflow_menu_item.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Secondary navigation pattern helping users understand hierarchy among
/// levels and navigate back through them.
class CarbonBreadcrumb extends StatefulWidget {
  const CarbonBreadcrumb({
    super.key,
    required this.children,
    this.noTrailingSlash = true,
    this.breadcrumbsLimit = 3,
  }) : assert(breadcrumbsLimit >= 3);

  final List<CarbonBreadcrumbItem> children;
  final bool noTrailingSlash;
  final int breadcrumbsLimit;

  @override
  State<CarbonBreadcrumb> createState() => _CarbonBreadcrumbState();
}

class _CarbonBreadcrumbState extends State<CarbonBreadcrumb> {
  final _menu = CarbonOverflowMenuController();

  @override
  void dispose() {
    _menu.dispose();
    super.dispose();
  }

  Widget _buildDivider(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).breadcrumb;
    return Text(
      '/',
      style: theme.typographyTokens
          .typeBodyDefaultMedium(context)
          .copyWith(color: tokens.colorSlash),
    );
  }

  List<Widget> _displayAllBreadcrumbs(BuildContext context) {
    if (widget.children.isEmpty) return const [];
    final divider = _buildDivider(context);
    final items = <Widget>[
      for (final item in widget.children) ...[item, divider],
    ];
    if (widget.noTrailingSlash) items.removeLast();
    return items;
  }

  List<Widget> _displayOverflowedBreadcrumbs(BuildContext context) {
    final working = List<CarbonBreadcrumbItem>.from(widget.children);
    final leading = working.removeAt(0);
    final last = working.removeLast();
    final secondLast = working.removeLast();
    final trailingItems = [secondLast, last];
    final hiddenItems = working;

    final overflowItem = CarbonOverflowMenu(
      controller: _menu,
      size: CarbonOverflowMenuSize.small,
      items: hiddenItems
          .map(
            (item) => CarbonOverflowMenuItem(
              child: item.child,
              onTap: () {
                item.onTap();
                _menu.close();
              },
            ),
          )
          .toList(),
      child: CarbonBreadcrumbItem(
        onTap: _menu.open,
        child: const Text('...'),
      ),
    );

    final divider = _buildDivider(context);
    final items = <Widget>[
      leading,
      divider,
      overflowItem,
      divider,
      for (final item in trailingItems) ...[item, divider],
    ];
    if (widget.noTrailingSlash) items.removeLast();
    return items;
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      children: widget.children.length > widget.breadcrumbsLimit
          ? _displayOverflowedBreadcrumbs(context)
          : _displayAllBreadcrumbs(context),
    );
  }
}
