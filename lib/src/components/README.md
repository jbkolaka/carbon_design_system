# Carbon Components Flutter

A Flutter implementation of IBM's [Carbon Design System](https://carbondesignsystem.com), kept in parity with [`carbon-components-ember`](https://github.com/IBM/carbon-components-ember) / [`@carbon/react`](https://react.carbondesignsystem.com): the same components, arguments and behavior, written as idiomatic Flutter widgets.

This package lives in this repository under `lib/src/` and is meant to be used as the shared Carbon component layer for Flutter apps.

## Install

Add the package to your Flutter app:

```sh
flutter pub add carbon_design_system
```

Or, when working inside this repository, depend on it by path/git as appropriate for your workspace.

This project targets Flutter/Dart:

- Dart SDK: `^3.14.0` (see `pubspec.yaml`)
- Flutter: stable channel compatible with the SDK above

## Set Up

Carbon's visual style is driven by design tokens. In Flutter, those tokens are provided by `AppThemeTokens` (a `ThemeExtension`) and exposed through `context.tokens`.

Configure the theme once in your app's root widget:

```dart
import 'package:flutter/material.dart';
import 'package:carbon_design_system/carbon_design_system.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Carbon Flutter',
      theme: AppTheme.white(),       // light
      darkTheme: AppTheme.gray100(), // dark
      themeMode: ThemeMode.system,   // follow system like Ember's preference: 'system'
      home: const HomePage(),
    );
  }
}
```

Available themes (Carbon v11): `AppTheme.white()`, `AppTheme.gray10()`, `AppTheme.gray90()`, `AppTheme.gray100()`.

Like Ember's `carbon.theme` service, the theme selects the active token set. To switch themes at runtime, change the `themeMode` / `theme` / `darkTheme` you provide to `MaterialApp` (for example from app settings), or rebuild with a different `AppTheme.*()`.

To use tokens in your own widgets (the equivalent of Carbon CSS tokens like `var(--cds-...)`):

```dart
Widget build(BuildContext context) {
  final tokens = context.tokens;
  return Container(
    color: tokens.background,
    padding: const EdgeInsets.all(16),
    child: Text('Hello', style: TextStyle(color: tokens.textPrimary)),
  );
}
```

## Use

Import components into your Dart code, from the package barrel or from each component's own module. In Flutter, prefer the barrel for app code; use per-component imports when you want a narrow dependency.

```dart
import 'package:carbon_design_system/carbon_design_system.dart';
// or: import 'package:carbon_design_system/components.dart';
// or: import 'package:carbon_design_system/components.dart';

class Demo extends StatelessWidget {
  const Demo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CTextField(label: 'Name'),
        const SizedBox(height: 8),
        CButton(
          label: 'Save',
          kind: CButtonKind.primary,
          onTap: () {},
        ),
        CButton.icon(
          icon: const Icon(Icons.add, size: 16),
          kind: CButtonKind.ghost,
          onTap: () {},
        ),
      ],
    );
  }
}
```

Icons are regular Flutter widgets (for example `Icon(...)` or Carbon-styled SVGs). Pass them to components that accept an icon, the same way Ember passes `@renderIcon`.

Components are plain Flutter widgets: constructor arguments are typed, and widgets compose with standard Flutter layout, semantics, and state management.

## Component mapping (Ember -> Flutter)

The Flutter API follows Ember/React naming where practical. Common mappings:

| Ember (`carbon-components-ember`) | Flutter (`carbon_design_system`) |
|---|---|
| `<Button @kind="primary" {{on "click" this.save}}>Save</Button>` | `CButton(label: 'Save', kind: CButtonKind.primary, onTap: save)` |
| `<Button @hasIconOnly={{true}} @iconDescription="Add" @renderIcon={{Add}} />` | `CButton.icon(icon: Icon(Icons.add), onTap: ...)` |
| `<TextInput @labelText="Name" @helperText="..." />` | `CTextField(label: 'Name', description: '...')` (or `CTextInput` alias) |
| `<Checkbox @labelText="Accept" @checked={{this.checked}} />` | `CCheckbox(label: 'Accept', checked: checked, onChanged: ...)` |
| `<Toggle @labelText="On" @toggled={{this.on}} />` | `CToggle(labelText: 'On', value: on, onToggle: ...)` |
| `<Tag @type="blue">Running</Tag>` | `CTag(text: 'Running', type: CTagType.blue)` |
| `<Accordion>` / `<AccordionItem @title="...">` | `CAccordion(props: CAccordionProps(items: [CAccordionItem(title: '...', content: ...)]))` |
| `<Select>` | `CSelect<T>(items: [...], value: ..., onChanged: ...)` |
| `<Search @placeholder="Search" />` | `CSearch(placeholder: 'Search', onChange: ...)` |
| `<Link @href="...">` | `CLink(url: '...', caption: '...', onTap: ...)` |
| `<InlineNotification @kind="info" @title="..." />` | `CNotification.inline(kind: CNotificationKind.info, title: Text('...'), subtitle: ...)` |
| `<ToastNotification ... />` | `CNotification.toast(...)` |
| `<ProgressBar @label="..." @value={{25}} />` | `CProgressBar(label: '...', value: 25, max: 100)` |
| `<Loading @small={{true}} />` | `CLoading(small: true, withOverlay: false)` |
| `<InlineLoading @description="..." />` | `CInlineLoading(description: '...')` |
| `<CodeSnippet @type="multi">` | `CCodeSnippet(type: CCodeSnippetType.multi, code: '...')` |
| `<Breadcrumb>` / `<BreadcrumbItem>` | `CBreadcrumb(items: [CBreadcrumbItem(label: 'Home')])` |
| `<Tabs>` | `CTabs(items: [...])` |
| `<Modal>` / `<ComposedModal>` | `CModal` / modal components |
| `<Stack @gap={{5}} @orientation="vertical">` | `CStack(gap: 16, orientation: Axis.vertical, children: [...])` |
| `<List>` / `<ListItem>` | `CList(ordered: false, items: [...])` / `CListItem(...)` |

Notes:
- Ember's `@argument` naming maps to Dart named constructor parameters.
- Ember actions like `{{on "click"}}` / `@onClick` map to Dart callbacks like `onTap` / `onChanged` / `onToggle`.
- Ember yielded blocks map to `child` / `children` / `content` / builder parameters.

## Examples

### Button

```dart
CButton(label: 'Primary', kind: CButtonKind.primary, onTap: () {})
CButton(label: 'Secondary', kind: CButtonKind.secondary, onTap: () {})
CButton(label: 'Danger', kind: CButtonKind.danger, onTap: () {})
CButton(label: 'Ghost', kind: CButtonKind.ghost, onTap: () {})
```

Kinds: `primary`, `secondary`, `tertiary`, `ghost`, `danger`. Sizes: `sm`, `md`, `regular`.

### Text input

```dart
CTextField(
  label: 'Email',
  hint: 'you@example.com',
  description: 'Helper text',
  onChanged: (value) {},
)

CTextInput( // Ember-name alias
  label: 'Password',
  obscureText: true,
)
```

### Accordion

```dart
CAccordion(
  props: CAccordionProps(
    items: const [
      CAccordionItem(title: 'Section 1', content: Text('Content 1')),
      CAccordionItem(title: 'Section 2', content: Text('Content 2')),
    ],
  ),
)
```

### Tag

```dart
CTag(text: 'Running', type: CTagType.blue)
CTag(text: 'Done', type: CTagType.green, size: CTagSize.sm)
CDismissibleTag(text: 'Filter', onClose: () {})
CSelectableTag(text: 'Option', selected: true, onSelectionChange: (v) {})
```

### Notification

```dart
CNotification.inline(
  kind: CNotificationKind.success,
  title: const Text('Success'),
  subtitle: const Text('Your changes were saved.'),
  onCloseButtonTap: () {},
)
```

### Progress bar

```dart
CProgressBar(label: 'Uploading', value: 25, max: 100)
CProgressBar(label: 'Loading', value: null) // indeterminate
```

### Loading / Inline loading

```dart
const CLoading(description: 'Loading')
const CInlineLoading(status: CInlineLoadingStatus.active, description: 'Loading data...')
```

### Code snippet

```dart
const CCodeSnippet(code: 'flutter pub get')
const CCodeSnippet(type: CCodeSnippetType.multi, code: 'line 1\nline 2\nline 3')
```

## Component structure

Each component mirrors the Ember "one component per module" layout in a Flutter-friendly form:

```text
component_name/
  index.dart                 # barrel export
  component_name.props.dart  # args/enums/config (Ember args equivalent)
  component_name.styles.dart # token/style resolvers (Carbon token mapping)
  component_name.widget.dart # Flutter widget implementation (template/behavior)
```

This keeps the public API small, makes token mapping explicit, and makes it easy to port components from `carbon-components-ember/src/components/`.

## Source of truth

- Ember reference implementation: `/home/jkolaka/carbon-components-ember/carbon-components-ember/src/components`
- Flutter components: `lib/src/components/`
- Theme/tokens: `lib/src/themes/`

When porting a component, match the Ember component's name, supported kinds/sizes/states, and default behavior, then adapt to idiomatic Flutter (widgets, callbacks, `BuildContext`, accessibility/semantics).

## Notes

- Use `context.tokens` for colors/semantic tokens; avoid hardcoded Carbon hex values in widgets when a token exists.
- Use `CEnable(value: false, child: ...)` to disable a subtree (Carbon-style inherited disabled state).
- Some legacy Flutter names are kept for compatibility; Ember-name aliases are added where helpful (e.g. `CTextInput`).

## License

See the repository license.
