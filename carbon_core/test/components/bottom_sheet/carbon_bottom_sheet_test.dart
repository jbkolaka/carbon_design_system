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

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:carbon_core/components/bottom_sheet/internal/carbon_bottom_sheet_constants.dart';
import 'package:carbon_core/components/bottom_sheet/carbon_bottom_sheet_scaffold.dart';

void main() {
  // ── CarbonBottomSheetConstants ─────────────────────────────────────────────
  group('CarbonBottomSheetConstants', () {
    test('handleWidth is 32 dp', () {
      expect(CarbonBottomSheetConstants.handleWidth, 32.0);
    });

    test('handleHeight is 4 dp', () {
      expect(CarbonBottomSheetConstants.handleHeight, 4.0);
    });

    test('handleRadius is positive', () {
      expect(CarbonBottomSheetConstants.handleRadius, greaterThan(0));
    });
  });

  // ── CarbonBottomSheetScaffold ─────────────────────────────────────────────
  group('CarbonBottomSheetScaffold', () {
    test('default sheetDragHandle is true', () {
      final sheet = CarbonBottomSheetScaffold(
        sheetContent: (_) => const SizedBox(),
        content: (_) => const SizedBox(),
      );
      expect(sheet.sheetDragHandle, true);
    });

    test('default sheetSwipeEnabled is true', () {
      final sheet = CarbonBottomSheetScaffold(
        sheetContent: (_) => const SizedBox(),
        content: (_) => const SizedBox(),
      );
      expect(sheet.sheetSwipeEnabled, true);
    });

    test('default sheetPeekHeight is kCarbonBottomSheetPeekHeight', () {
      final sheet = CarbonBottomSheetScaffold(
        sheetContent: (_) => const SizedBox(),
        content: (_) => const SizedBox(),
      );
      expect(sheet.sheetPeekHeight, kCarbonBottomSheetPeekHeight);
    });

    test('custom parameters are stored correctly', () {
      final sheet = CarbonBottomSheetScaffold(
        sheetDragHandle: false,
        sheetSwipeEnabled: false,
        sheetPeekHeight: 100,
        sheetContent: (_) => const SizedBox(),
        content: (_) => const SizedBox(),
      );
      expect(sheet.sheetDragHandle, false);
      expect(sheet.sheetSwipeEnabled, false);
      expect(sheet.sheetPeekHeight, 100);
    });
  });
}
