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

const double _maxWidth = 1584;
const double _xlgWidth = 1312;
const double _lgWidth = 1056;
const double _mdWidth = 672;

/// Returns the Carbon grid breakpoint label for [width].
String breakpointLabel(double width) {
  if (width >= _maxWidth) return 'max';
  if (width >= _xlgWidth) return 'xlg';
  if (width >= _lgWidth) return 'lg';
  if (width >= _mdWidth) return 'md';
  return 'sm';
}
