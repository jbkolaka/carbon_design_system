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

import 'dart:async';
import 'dart:js_interop';

import 'package:carbon_core/components/file_upload/carbon_file_upload.dart';
import 'package:web/web.dart' as web;

Future<List<CarbonFileUploadFile>> pickFiles({
  required bool multiple,
  required List<String> accept,
}) {
  final completer = Completer<List<CarbonFileUploadFile>>();
  final input = web.HTMLInputElement()
    ..type = 'file'
    ..multiple = multiple
    ..accept = accept.join(',')
    ..style.display = 'none';

  void finish(List<CarbonFileUploadFile> files) {
    if (completer.isCompleted) return;
    completer.complete(files);
    input.remove();
  }

  input.addEventListener(
    'change',
    ((web.Event _) {
      final selected = <CarbonFileUploadFile>[];
      final files = input.files;
      if (files != null) {
        for (var index = 0; index < files.length; index++) {
          final file = files.item(index);
          if (file == null) continue;
          selected.add(
            CarbonFileUploadFile(
              id: '${DateTime.now().microsecondsSinceEpoch}-$index-${file.name}',
              name: file.name,
              sizeBytes: file.size,
              mimeType: file.type,
              source: file,
            ),
          );
        }
      }
      finish(selected);
    }).toJS,
  );
  input.addEventListener('cancel', ((web.Event _) => finish(const [])).toJS);
  web.document.body?.append(input);
  input.click();
  return completer.future;
}
