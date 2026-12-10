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

/// {@category Pagination}
library;

import 'package:carbon_core/components/pagination/internal/carbon_pagination_style_modifier.dart';
import 'package:carbon_global_raw_tokens/color_raw_tokens.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Density variants for [CarbonPagination].
enum CarbonPaginationSize { small, medium, large, xl }

/// Theme-aware pagination controls with page navigation and page-size choice.
class CarbonPagination extends StatefulWidget {
  const CarbonPagination({
    super.key,
    required this.totalItems,
    this.initialPage = 1,
    this.pageSize = 10,
    this.pageSizes = const <int>[10, 20, 30, 40, 50],
    this.size = CarbonPaginationSize.medium,
    this.showPageSizeSelector = true,
    this.itemsPerPageLabel = 'Items per page',
    this.onPageChanged,
    this.onPageSizeChanged,
  });

  final int totalItems;
  final int initialPage;
  final int pageSize;
  final List<int> pageSizes;
  final CarbonPaginationSize size;
  final bool showPageSizeSelector;
  final String itemsPerPageLabel;
  final ValueChanged<int>? onPageChanged;
  final ValueChanged<int>? onPageSizeChanged;

  @override
  State<CarbonPagination> createState() => _CarbonPaginationState();
}

class _CarbonPaginationState extends State<CarbonPagination> {
  late int _currentPage;
  late int _pageSize;
  late final TextEditingController _pageController;

  int get _pageCount =>
      (widget.totalItems / _pageSize).ceil().clamp(1, 1 << 31).toInt();

  int get _totalItems => widget.totalItems < 0 ? 0 : widget.totalItems;

  int get _startItem =>
      _totalItems == 0 ? 0 : ((_currentPage - 1) * _pageSize) + 1;

  int get _endItem => (_currentPage * _pageSize).clamp(0, _totalItems).toInt();

  @override
  void initState() {
    super.initState();
    _pageSize = _normalizedPageSize(widget.pageSize);
    _currentPage = _normalizedPage(widget.initialPage);
    _pageController = TextEditingController(text: '$_currentPage');
  }

  @override
  void didUpdateWidget(covariant CarbonPagination oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.pageSize != oldWidget.pageSize) {
      _pageSize = _normalizedPageSize(widget.pageSize);
    }
    if (widget.initialPage != oldWidget.initialPage) {
      _currentPage = _normalizedPage(widget.initialPage);
    } else {
      _currentPage = _normalizedPage(_currentPage);
    }
    _syncPageField();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).pagination;
    final space = theme.spaceScheme(context);
    final height = CarbonPaginationStyleModifier.getControlHeight(
      context,
      widget.size,
    );

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: tokens.spacePaddingInline,
        vertical: space.fixedExtraSmall,
      ),
      decoration: BoxDecoration(
        color: tokens.colorBg,
        border: Border(top: BorderSide(color: tokens.colorBorder)),
      ),
      child: Semantics(
        container: true,
        label: 'Pagination',
        child: Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: space.fixedMedium,
          runSpacing: space.fixedExtraSmall,
          children: [
            _buildRange(context),
            Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: space.fixedExtraSmall,
              children: [
                if (widget.showPageSizeSelector)
                  _buildPageSizeSelector(context),
                _buildPageNavigation(context, height),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRange(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).pagination;
    return Semantics(
      liveRegion: true,
      child: Text(
        '$_startItem–$_endItem of $_totalItems items',
        style: theme.typographyTokens
            .typeBodyDefaultMedium(context)
            .copyWith(color: tokens.colorTextSecondary),
      ),
    );
  }

  Widget _buildPageSizeSelector(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).pagination;
    final colors = theme.colorScheme(context);
    final space = theme.spaceScheme(context);
    final sizes = _availablePageSizes;

    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: space.fixedExtraSmall,
      children: [
        Text(
          widget.itemsPerPageLabel,
          style: theme.typographyTokens
              .typeBodyDefaultMedium(context)
              .copyWith(color: tokens.colorText),
        ),
        DropdownButtonHideUnderline(
          child: DropdownButton<int>(
            value: _pageSize,
            dropdownColor: tokens.colorBg,
            style: theme.typographyTokens
                .typeBodyDefaultMedium(context)
                .copyWith(color: tokens.colorText),
            iconEnabledColor: tokens.colorIcon,
            focusColor: colors.focus,
            items: [
              for (final size in sizes)
                DropdownMenuItem<int>(value: size, child: Text('$size')),
            ],
            onChanged: _changePageSize,
          ),
        ),
      ],
    );
  }

  Widget _buildPageNavigation(BuildContext context, double height) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).pagination;
    final colors = theme.colorScheme(context);
    final space = theme.spaceScheme(context);
    final previousEnabled = _currentPage > 1;
    final nextEnabled = _currentPage < _pageCount;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildPageButton(
          context,
          icon: Icons.chevron_left,
          label: 'Previous page',
          enabled: previousEnabled,
          onPressed: () => _changePage(_currentPage - 1),
          height: height,
        ),
        Semantics(
          label: 'Page number, $_currentPage of $_pageCount',
          child: SizedBox(
            width: 56,
            height: height,
            child: TextField(
              controller: _pageController,
              enabled: _pageCount > 1,
              textAlign: TextAlign.center,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              onSubmitted: _submitPage,
              style: theme.typographyTokens
                  .typeBodyDefaultMedium(context)
                  .copyWith(color: tokens.colorText),
              decoration: InputDecoration(
                isDense: true,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: space.fixedTwoExtraSmall,
                  vertical: space.fixedExtraSmall,
                ),
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: tokens.colorBorder),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: tokens.colorBorder),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: colors.focus, width: 2),
                ),
              ),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: space.fixedTwoExtraSmall),
          child: Text(
            'of $_pageCount',
            style: theme.typographyTokens
                .typeBodyDefaultMedium(context)
                .copyWith(color: tokens.colorTextSecondary),
          ),
        ),
        _buildPageButton(
          context,
          icon: Icons.chevron_right,
          label: 'Next page',
          enabled: nextEnabled,
          onPressed: () => _changePage(_currentPage + 1),
          height: height,
        ),
      ],
    );
  }

  Widget _buildPageButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required bool enabled,
    required VoidCallback onPressed,
    required double height,
  }) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).pagination;
    final colors = theme.colorScheme(context);

    return Semantics(
      button: true,
      enabled: enabled,
      label: label,
      child: Tooltip(
        message: label,
        child: Material(
          color: ColorRawTokens.transparent,
          child: InkWell(
            onTap: enabled ? onPressed : null,
            focusColor: colors.focus,
            hoverColor: colors.layer02,
            splashColor: colors.actionSelected,
            child: SizedBox(
              width: height,
              height: height,
              child: Icon(
                icon,
                size: 20,
                color: enabled ? tokens.colorIcon : tokens.colorTextDisabled,
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<int> get _availablePageSizes {
    final sizes = widget.pageSizes.where((s) => s > 0).toSet().toList()..sort();
    if (sizes.isEmpty) return <int>[_pageSize];
    if (!sizes.contains(_pageSize)) {
      sizes
        ..add(_pageSize)
        ..sort();
    }
    return sizes;
  }

  int _normalizedPageSize(int size) {
    if (size <= 0) return 10;
    final validSizes = widget.pageSizes.where((value) => value > 0);
    return validSizes.isEmpty || validSizes.contains(size)
        ? size
        : validSizes.first;
  }

  int _normalizedPage(int page) => page.clamp(1, _pageCount).toInt();

  void _syncPageField() {
    final text = '$_currentPage';
    if (_pageController.text != text) _pageController.text = text;
  }

  void _changePage(int page) {
    final nextPage = _normalizedPage(page);
    if (nextPage == _currentPage) return;
    setState(() {
      _currentPage = nextPage;
      _syncPageField();
    });
    widget.onPageChanged?.call(nextPage);
  }

  void _changePageSize(int? pageSize) {
    if (pageSize == null || pageSize <= 0 || pageSize == _pageSize) return;
    setState(() {
      _pageSize = pageSize;
      _currentPage = 1;
      _syncPageField();
    });
    widget.onPageSizeChanged?.call(pageSize);
    widget.onPageChanged?.call(1);
  }

  void _submitPage(String value) {
    final page = int.tryParse(value);
    if (page == null) {
      _syncPageField();
      return;
    }
    _changePage(page);
    _syncPageField();
  }
}
