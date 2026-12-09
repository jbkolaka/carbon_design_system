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

/// @nodoc
library;

import 'package:carbon_core/components/file_upload/carbon_file_upload.dart';

Future<List<CarbonFileUploadFile>> pickFiles({
  required bool multiple,
  required List<String> accept,
}) {
  throw UnsupportedError(
    'Provide CarbonFileUpload.onBrowse to use a native file picker.',
  );
}
