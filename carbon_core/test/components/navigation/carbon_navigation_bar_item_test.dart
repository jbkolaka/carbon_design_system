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

import 'package:flutter_test/flutter_test.dart';
import 'package:carbon_core/components/navigation/carbon_navigation_bar_item.dart';

void main() {
  group('CarbonNavigationBarItem API', () {
    test(
      'CarbonNavigationBarItem constructor works with required parameters',
      () {
        const item = CarbonNavigationBarItem(
          icon: 'assets/test.svg',
          label: 'Test',
        );

        expect(item.icon, 'assets/test.svg');
        expect(item.label, 'Test');
        expect(item.badge, isNull);
      },
    );

    test('CarbonNavigationBarItem constructor works with badge', () {
      const badge = CarbonNavigationBarItemBadge(
        contentDescription: 'Test Badge',
        count: 5,
      );

      const item = CarbonNavigationBarItem(
        icon: 'assets/test.svg',
        label: 'Test',
        badge: badge,
      );

      expect(item.icon, 'assets/test.svg');
      expect(item.label, 'Test');
      expect(item.badge, isNotNull);
      expect(item.badge?.contentDescription, 'Test Badge');
      expect(item.badge?.count, 5);
      expect(item.badge?.hasCount, isTrue);
    });

    test('CarbonNavigationBarItemBadge with no count', () {
      const badge = CarbonNavigationBarItemBadge(
        contentDescription: 'Test Badge',
      );

      expect(badge.contentDescription, 'Test Badge');
      expect(badge.count, isNull);
      expect(badge.hasCount, isFalse);
    });

    test('CarbonNavigationBarItemBadge with count', () {
      const badge = CarbonNavigationBarItemBadge(
        contentDescription: 'Test Badge',
        count: 10,
      );

      expect(badge.contentDescription, 'Test Badge');
      expect(badge.count, 10);
      expect(badge.hasCount, isTrue);
    });
  });
}
