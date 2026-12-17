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

import 'package:carbon_core/components/treeview/carbon_treeview.dart';
import 'package:flutter/foundation.dart';
import 'package:wingu_database/data/repositories/database_schema_repository.dart';

/// View model for the database schema feature.
///
/// Extends [ChangeNotifier] so the view can rebuild when the UI state
/// changes. The exposed state is an immutable snapshot: callers can read
/// [selectedLabel] but cannot modify it directly.
class DatabaseSchemaViewModel extends ChangeNotifier {
  DatabaseSchemaViewModel({required this._databaseSchemaRepository});

  final DatabaseSchemaRepository _databaseSchemaRepository;

  String? _selectedLabel;

  /// Label of the currently selected database, table, or column.
  ///
  /// Falls back to the initial selection ('production_db') until a node
  /// is activated.
  String get selectedLabel => _selectedLabel ?? 'production_db';

  /// The schema domain models (tree nodes).
  List<CarbonTreeViewNode> get schema => _databaseSchemaRepository.getSchema();

  /// Records [node] as the active selection and notifies listeners.
  void onNodeActivate(CarbonTreeViewNode node) {
    _selectedLabel = node.label;
    notifyListeners();
  }
}
