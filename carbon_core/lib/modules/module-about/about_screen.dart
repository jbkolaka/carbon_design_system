/*
 * Software Name : Carbon Design System Flutter
 * SPDX-FileCopyrightText: Copyright (c) IBM Corp.
 * SPDX-License-Identifier: Apache-2.0
 *
 * This software is distributed under the Apache-2.0 license,
 * the text of which is available at https://www.apache.org/licenses/LICENSE-2.0
 * or see the "LICENSE" file for more details.
 *
 * Software description: Flutter library of reusable graphical components for Android and iOS
 */

/// @nodoc

/// @nodoc
library;

import 'package:material_ui/material_ui.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About'),
      ),
      body: const Center(
        child: Text('This is the About screen.'),
      ),
    );
  }
}
