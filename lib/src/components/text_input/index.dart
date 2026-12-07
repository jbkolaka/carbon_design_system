/// Ember-parity alias for the Carbon TextInput component.
///
/// The Flutter implementation lives in `../text_field/` as [CTextField].
/// This barrel re-exports it under the Ember name.
library;

export '../text_field/index.dart';
import '../text_field/index.dart';

/// Constructor-compatible alias.
typedef CTextInput = CTextField;
