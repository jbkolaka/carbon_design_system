# Carbon Accessibility Plugin

Provides a high-contrast setting query for Carbon Flutter applications.

On Android, the plugin reads the system secure setting. On other platforms it
uses Flutter's `MediaQuery.highContrastOf(context)` accessibility value.

```dart
final highContrast =
    await CarbonAccessibilityPlugin.isHighContrastEnabled(context);
```

The Android implementation is adapted from Orange SA's OUDS Flutter
accessibility plugin. Its MIT license and copyright notice are retained in
`LICENSE`.

