/// Dart port of `packages/themes/tokens/Token.ts`.
library;
class Token {
  Token(this.name, {this.properties});

  final String name;
  final Map<String, Object?>? properties;
}
