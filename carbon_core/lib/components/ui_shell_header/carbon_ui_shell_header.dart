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

/// {@category UI Shell header}
library;

import 'package:carbon_core/components/menu/carbon_menu.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// A navigation link displayed in a [CarbonUiShellHeader].
class CarbonUiShellHeaderLink {
  const CarbonUiShellHeaderLink({
    required this.label,
    this.onPressed,
    this.isCurrent = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isCurrent;
}

/// An accessible icon action displayed at the end of a [CarbonUiShellHeader].
class CarbonUiShellHeaderAction {
  const CarbonUiShellHeaderAction({
    required this.label,
    required this.icon,
    this.onPressed,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onPressed;
}

/// Carbon-style application header with brand title, navigation links, menu,
/// and action buttons.
class CarbonUiShellHeader extends StatelessWidget
    implements PreferredSizeWidget {
  const CarbonUiShellHeader({
    super.key,
    required this.title,
    this.prefix,
    this.links = const [],
    this.actions = const [],
    this.menuItems = const [],
    this.menuIcon = Icons.menu,
    this.trailing,
    this.onMenuPressed,
    this.onTitlePressed,
    this.showMenuButton = true,
    this.height,
  });

  final String title;
  final String? prefix;
  final List<CarbonUiShellHeaderLink> links;
  final List<CarbonUiShellHeaderAction> actions;
  final List<CarbonMenuEntry> menuItems;
  final IconData menuIcon;
  final Widget? trailing;
  final VoidCallback? onMenuPressed;
  final VoidCallback? onTitlePressed;
  final bool showMenuButton;
  final double? height;

  @override
  Size get preferredSize => Size.fromHeight(height ?? 48.0);

  @override
  Widget build(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).uiShell;
    final colors = theme.colorScheme(context);
    final space = theme.spaceScheme(context);
    final resolvedHeight = height ?? tokens.sizeHeaderHeight;

    return Material(
      color: colors.background,
      child: Container(
        height: resolvedHeight,
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: tokens.colorHeaderBorder)),
        ),
        child: Row(
          children: [
            if (showMenuButton)
              menuItems.isEmpty
                  ? _HeaderIconButton(
                      label: 'Open navigation menu',
                      icon: menuIcon,
                      height: resolvedHeight,
                      onPressed: onMenuPressed,
                    )
                  : CarbonMenuAnchor(
                      items: menuItems,
                      minWidth: 240,
                      builder: (context, openMenu) => _HeaderIconButton(
                        label: 'Open navigation menu',
                        icon: menuIcon,
                        height: resolvedHeight,
                        onPressed: () {
                          onMenuPressed?.call();
                          openMenu();
                        },
                      ),
                    ),
            _Brand(
              title: title,
              prefix: prefix,
              onTitlePressed: onTitlePressed,
            ),
            if (links.isNotEmpty) ...[
              const VerticalDivider(width: 1, thickness: 1),
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      for (final link in links)
                        _HeaderLink(link: link, height: resolvedHeight),
                    ],
                  ),
                ),
              ),
            ] else
              const Spacer(),
            if (trailing != null)
              Padding(
                padding: EdgeInsets.only(right: space.fixedExtraSmall),
                child: trailing!,
              ),
            for (final action in actions)
              _HeaderIconButton(
                label: action.label,
                icon: action.icon,
                height: resolvedHeight,
                onPressed: action.onPressed,
              ),
          ],
        ),
      ),
    );
  }
}

class _Brand extends StatelessWidget {
  const _Brand({required this.title, this.prefix, this.onTitlePressed});

  final String title;
  final String? prefix;
  final VoidCallback? onTitlePressed;

  @override
  Widget build(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).uiShell;
    final space = theme.spaceScheme(context);

    return InkWell(
      onTap: onTitlePressed,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: tokens.spacePaddingInline),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (prefix != null && prefix!.isNotEmpty) ...[
              Text(
                prefix!,
                style: theme.typographyTokens
                    .typeBodyDefaultMedium(context)
                    .copyWith(color: tokens.colorTextSecondary),
              ),
              SizedBox(width: space.fixedExtraSmall),
            ],
            Text(
              title,
              style: theme.typographyTokens
                  .typeHeadingSmall(context)
                  .copyWith(color: tokens.colorText),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeaderLink extends StatelessWidget {
  const _HeaderLink({required this.link, required this.height});

  final CarbonUiShellHeaderLink link;
  final double height;

  @override
  Widget build(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).uiShell;
    final colors = theme.colorScheme(context);

    return InkWell(
      onTap: link.onPressed,
      child: Container(
        height: height,
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(horizontal: tokens.spacePaddingInline),
        decoration: BoxDecoration(
          border: link.isCurrent
              ? Border(bottom: BorderSide(color: colors.linkPrimary, width: 2))
              : null,
        ),
        child: Text(
          link.label,
          style: (link.isCurrent
                      ? theme.typographyTokens.typeLabelStrongMedium(context)
                      : theme.typographyTokens.typeBodyDefaultMedium(context))
                  .copyWith(
                color: link.isCurrent
                    ? tokens.colorText
                    : tokens.colorTextSecondary,
              ),
        ),
      ),
    );
  }
}

class _HeaderIconButton extends StatelessWidget {
  const _HeaderIconButton({
    required this.label,
    required this.icon,
    required this.height,
    this.onPressed,
  });

  final String label;
  final IconData icon;
  final double height;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).uiShell;
    return SizedBox(
      width: tokens.sizeHeaderHeight,
      height: height,
      child: IconButton(
        tooltip: label,
        onPressed: onPressed,
        icon: Icon(icon, size: tokens.sizeHeaderIcon, color: tokens.colorIcon),
      ),
    );
  }
}
