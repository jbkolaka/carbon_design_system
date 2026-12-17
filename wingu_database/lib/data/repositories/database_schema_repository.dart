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
import 'package:wingu_database/domain/models/database_schema_nodes.dart';

/// Repository for the database schema data.
///
/// The schema is currently static, so this repository simply exposes
/// the domain models (the tree nodes) to the UI layer.
class DatabaseSchemaRepository {
  const DatabaseSchemaRepository();

  /// Returns the schema domain models (tree nodes).
  List<CarbonTreeViewNode> getSchema() => databaseSchemaNodes;
}
