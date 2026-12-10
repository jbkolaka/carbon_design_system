import 'package:flutter/material.dart';
import 'package:carbon_accessibility_plugin/carbon_accessibility_plugin.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Carbon Accessibility',
      home: Builder(
        builder: (context) => Scaffold(
          appBar: AppBar(title: const Text('Carbon Accessibility')),
          body: Center(
            child: FutureBuilder<bool>(
              future: CarbonAccessibilityPlugin.isHighContrastEnabled(context),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Text(
                    'Unable to read high contrast: ${snapshot.error}',
                  );
                }
                if (!snapshot.hasData) {
                  return const CircularProgressIndicator();
                }
                return Text(
                  'High contrast is ${snapshot.data! ? 'enabled' : 'disabled'}.',
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
