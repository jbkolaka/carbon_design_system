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

/// Database schema tree data for the database schema feature.
const List<CarbonTreeViewNode> databaseSchemaNodes = <CarbonTreeViewNode>[
  CarbonTreeViewNode(
    id: 'db-prod',
    label: 'production_db',
    expandedByDefault: true,
    children: <CarbonTreeViewNode>[
      CarbonTreeViewNode(
        id: 'tbl-users',
        label: 'users',
        children: <CarbonTreeViewNode>[
          CarbonTreeViewNode(id: 'col-users-id', label: 'id'),
          CarbonTreeViewNode(id: 'col-users-email', label: 'email'),
          CarbonTreeViewNode(id: 'col-users-created', label: 'created_at'),
        ],
      ),
      CarbonTreeViewNode(
        id: 'tbl-orders',
        label: 'orders',
        children: <CarbonTreeViewNode>[
          CarbonTreeViewNode(id: 'col-orders-id', label: 'id'),
          CarbonTreeViewNode(id: 'col-orders-total', label: 'total'),
        ],
      ),
    ],
  ),
  CarbonTreeViewNode(
    id: 'db-staging',
    label: 'staging_db',
    children: <CarbonTreeViewNode>[
      CarbonTreeViewNode(id: 'tbl-audit', label: 'audit_log'),
    ],
  ),
];
