import 'token.dart';

/// Dart port of `packages/themes/tokens/TokenSet.ts`.
class TokenSet {
  TokenSet(this.name, {this.tokens = const []});

  final String name;
  final List<Token> tokens;

  List<Token> getTokens() => tokens;
}
