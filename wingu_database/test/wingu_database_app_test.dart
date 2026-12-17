//
// Software Name: Carbon Design System Flutter
// SPDX-FileCopyrightText: Copyright (c) IBM Corp.
// SPDX-License-Identifier: Apache-2.0
//
// This software is licensed under the Apache-2.0 license,
// the text of which is available at https://www.apache.org/licenses/LICENSE-2.0.
//
// Software description: Wingu Database app using Carbon Design System Flutter.
//

import 'package:flutter_test/flutter_test.dart';
import 'package:wingu_database/ui/wingu_database_app.dart';

void main() {
  testWidgets('App renders Carbon header and tree view', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const WinguDatabaseApp());
    await tester.pumpAndSettle();

    expect(find.text('Database'), findsOneWidget);
    expect(find.text('Databases'), findsOneWidget);
    expect(find.text('production_db'), findsWidgets);
    expect(find.text('users'), findsOneWidget);
  });
}
