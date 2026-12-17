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

import 'package:carbon_core/components/ui_shell_header/carbon_ui_shell_header.dart';
import 'package:carbon_core/l10n/gen/carbon_localizations.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:carbon_theme_contract/carbon_theme_contract.dart';
import 'package:carbon_theme_g100/g100_theme.dart';
import 'package:carbon_theme_white/white_theme.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:material_ui/material_ui.dart' hide GlobalMaterialLocalizations;
import 'package:material_ui/material_ui.dart' as material_ui;
import 'package:cupertino_ui/cupertino_ui.dart' as cupertino_ui;
import 'package:provider/provider.dart';
import 'package:wingu_database/data/repositories/database_schema_repository.dart';
import 'package:wingu_database/database_schema/view_models/database_schema_view_model.dart';
import 'package:wingu_database/database_schema/widgets/database_schema_screen.dart';

/// Root application widget for the Wingu Database demo.
///
/// Builds the Material app shell, wraps it with [CarbonTheme] using the
/// active theme contract, registers Carbon localizations, and hosts the
/// database schema feature.
class WinguDatabaseApp extends StatefulWidget {
  const WinguDatabaseApp({super.key});

  @override
  State<WinguDatabaseApp> createState() => _WinguDatabaseAppState();
}

class _WinguDatabaseAppState extends State<WinguDatabaseApp> {
  ThemeMode _themeMode = ThemeMode.light;

  CarbonThemeContract get _themeContract =>
      _themeMode == ThemeMode.dark ? G100Theme() : WhiteTheme();

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.dark
          ? ThemeMode.light
          : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<DatabaseSchemaRepository>(
          create: (context) => const DatabaseSchemaRepository(),
        ),
      ],
      child: MaterialApp(
        title: 'Wingu Database',
        debugShowCheckedModeBanner: false,
        builder: (context, child) {
          return CarbonTheme(
            themeContract: _themeContract,
            themeMode: _themeMode,
            onColoredSurface: false,
            child: child ?? const SizedBox.shrink(),
          );
        },
        theme: _themeContract.themeData,
        darkTheme: _themeContract.darkThemeData,
        themeMode: _themeMode,
        home: Builder(
          builder: (context) {
            return Column(
              children: [
                CarbonUiShellHeader(
                  prefix: 'Wingu',
                  title: 'Database',
                  showMenuButton: false,
                  actions: [
                    CarbonUiShellHeaderAction(
                      label: _themeMode == ThemeMode.dark
                          ? 'Switch to light theme'
                          : 'Switch to dark theme',
                      icon: _themeMode == ThemeMode.dark
                          ? Icons.light_mode
                          : Icons.dark_mode,
                      onPressed: _toggleTheme,
                    ),
                  ],
                ),
                Expanded(
                  child: DatabaseSchemaScreen(
                    viewModel: DatabaseSchemaViewModel(
                      databaseSchemaRepository: context
                          .read<DatabaseSchemaRepository>(),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
        supportedLocales: CarbonLocalizations.supportedLocales,
        localizationsDelegates: const [
          CarbonLocalizations.delegate,
          material_ui.GlobalMaterialLocalizations.delegate,
          cupertino_ui.GlobalCupertinoLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
      ),
    );
  }
}
