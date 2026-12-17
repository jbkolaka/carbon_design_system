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

/// {@category Date picker}
library;

import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:carbon_global_raw_tokens/color_raw_tokens.dart';
import 'package:material_ui/material_ui.dart';

/// Selection mode for [CarbonDatePicker].
enum CarbonDatePickerMode { single, range }

/// Theme-aware Carbon DatePicker supporting single-date and range selection.
class CarbonDatePicker extends StatefulWidget {
  const CarbonDatePicker({
    super.key,
    this.mode = CarbonDatePickerMode.single,
    this.label = 'Date',
    this.placeholder,
    this.helperText,
    this.initialDate,
    this.initialDateRange,
    this.firstDate,
    this.lastDate,
    this.disabled = false,
    this.onDateChanged,
    this.onDateRangeChanged,
  });

  final CarbonDatePickerMode mode;
  final String label;
  final String? placeholder;
  final String? helperText;
  final DateTime? initialDate;
  final DateTimeRange? initialDateRange;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final bool disabled;
  final ValueChanged<DateTime>? onDateChanged;
  final ValueChanged<DateTimeRange>? onDateRangeChanged;

  @override
  State<CarbonDatePicker> createState() => _CarbonDatePickerState();
}

class _CarbonDatePickerState extends State<CarbonDatePicker> {
  late final TextEditingController _controller;
  DateTime? _date;
  DateTimeRange? _dateRange;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    _date = widget.initialDate;
    _dateRange = widget.initialDateRange;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant CarbonDatePicker oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialDate != oldWidget.initialDate) {
      _date = widget.initialDate;
    }
    if (widget.initialDateRange != oldWidget.initialDateRange) {
      _dateRange = widget.initialDateRange;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).datePicker;
    final colors = theme.colorScheme(context);

    final value = widget.mode == CarbonDatePickerMode.single
        ? (_date == null ? null : _formatDate(_date!))
        : (_dateRange == null
              ? null
              : '${_formatDate(_dateRange!.start)} – ${_formatDate(_dateRange!.end)}');
    final text = value ?? '';
    if (_controller.text != text) _controller.text = text;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          widget.label,
          style: theme.typographyTokens
              .typeBodyStrongMedium(context)
              .copyWith(
                color: widget.disabled ? colors.textDisabled : tokens.colorText,
              ),
        ),
        SizedBox(height: tokens.spaceHelperGap),
        Semantics(
          label: widget.label,
          value: value ?? widget.placeholder ?? 'No date selected',
          child: SizedBox(
            height: tokens.sizeHeight,
            child: TextField(
              controller: _controller,
              readOnly: true,
              enabled: !widget.disabled,
              onTap: _openPicker,
              style: theme.typographyTokens
                  .typeBodyDefaultMedium(context)
                  .copyWith(
                    color: widget.disabled
                        ? colors.textDisabled
                        : tokens.colorText,
                  ),
              decoration: InputDecoration(
                hintText: value == null ? widget.placeholder : null,
                hintStyle: TextStyle(color: tokens.colorTextPlaceholder),
                filled: true,
                fillColor: tokens.colorBg,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: tokens.spacePaddingInline,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.zero,
                  borderSide: BorderSide(
                    color: tokens.colorBorder,
                    width: tokens.borderWidth,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.zero,
                  borderSide: BorderSide(
                    color: tokens.colorBorderFocus,
                    width: 2,
                  ),
                ),
                disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.zero,
                  borderSide: BorderSide(
                    color: colors.borderMuted,
                    width: tokens.borderWidth,
                  ),
                ),
                suffixIcon: IconButton(
                  tooltip: 'Open calendar',
                  onPressed: widget.disabled ? null : _openPicker,
                  icon: const Icon(Icons.calendar_month_outlined),
                  color: tokens.colorIcon,
                ),
              ),
            ),
          ),
        ),
        if (widget.helperText != null) ...[
          SizedBox(height: tokens.spaceHelperGap),
          Text(
            widget.helperText!,
            style: theme.typographyTokens
                .typeLabelDefaultSmall(context)
                .copyWith(color: tokens.colorTextHelper),
          ),
        ],
      ],
    );
  }

  Future<void> _openPicker() async {
    if (widget.disabled) return;
    final firstDate = DateUtils.dateOnly(widget.firstDate ?? DateTime(1900));
    final lastDate = DateUtils.dateOnly(widget.lastDate ?? DateTime(2100));
    if (lastDate.isBefore(firstDate)) return;
    final initialDate = _clampDate(
      _date ?? DateTime.now(),
      firstDate,
      lastDate,
    );

    if (widget.mode == CarbonDatePickerMode.single) {
      final selected = await showDatePicker(
        context: context,
        initialDate: initialDate,
        firstDate: firstDate,
        lastDate: lastDate,
        builder: _themedPicker,
      );
      if (!mounted || selected == null) return;
      final normalized = DateUtils.dateOnly(selected);
      setState(() => _date = normalized);
      widget.onDateChanged?.call(normalized);
      return;
    }

    final initialRange = _validInitialRange(_dateRange, firstDate, lastDate);
    final selectedRange = await showDateRangePicker(
      context: context,
      initialDateRange: initialRange,
      firstDate: firstDate,
      lastDate: lastDate,
      builder: _themedPicker,
    );
    if (!mounted || selectedRange == null) return;
    final range = DateTimeRange(
      start: DateUtils.dateOnly(selectedRange.start),
      end: DateUtils.dateOnly(selectedRange.end),
    );
    setState(() => _dateRange = range);
    widget.onDateRangeChanged?.call(range);
  }

  Widget _themedPicker(BuildContext context, Widget? child) {
    final carbonTheme = CarbonTheme.of(context);
    final colors = carbonTheme.colorScheme(context);
    final theme = Theme.of(context);
    return Theme(
      data: theme.copyWith(
        colorScheme: theme.colorScheme.copyWith(
          primary: colors.actionEnabled,
          onPrimary: colors.textOnColor,
          surface: colors.layer01,
          onSurface: colors.textPrimary,
        ),
        datePickerTheme: DatePickerThemeData(
          backgroundColor: colors.layer01,
          surfaceTintColor: ColorRawTokens.transparent,
          headerBackgroundColor: colors.layer01,
          headerForegroundColor: colors.textPrimary,
          dayBackgroundColor: WidgetStateProperty.resolveWith<Color?>((states) {
            if (states.contains(WidgetState.selected)) {
              return colors.actionEnabled;
            }
            return null;
          }),
          dayForegroundColor: WidgetStateProperty.resolveWith<Color?>((states) {
            if (states.contains(WidgetState.selected)) {
              return colors.textOnColor;
            }
            if (states.contains(WidgetState.disabled)) {
              return colors.textDisabled;
            }
            return colors.textPrimary;
          }),
          todayForegroundColor: WidgetStatePropertyAll<Color?>(
            colors.interactive,
          ),
          todayBorder: BorderSide(color: colors.interactive),
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        ),
      ),
      child: child ?? const SizedBox.shrink(),
    );
  }

  DateTimeRange? _validInitialRange(
    DateTimeRange? range,
    DateTime firstDate,
    DateTime lastDate,
  ) {
    if (range == null) return null;
    final start = _clampDate(range.start, firstDate, lastDate);
    final end = _clampDate(range.end, firstDate, lastDate);
    if (end.isBefore(start)) return null;
    return DateTimeRange(start: start, end: end);
  }

  DateTime _clampDate(DateTime date, DateTime firstDate, DateTime lastDate) {
    final normalized = DateUtils.dateOnly(date);
    if (normalized.isBefore(firstDate)) return firstDate;
    if (normalized.isAfter(lastDate)) return lastDate;
    return normalized;
  }

  String _formatDate(DateTime date) =>
      MaterialLocalizations.of(context).formatMediumDate(date);
}
