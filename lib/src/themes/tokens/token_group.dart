import 'token.dart';

/// Dart port of `packages/themes/tokens/TokenGroup.ts`.
class TokenGroup {
  TokenGroup(this.name, {this.tokens = const []});

  final String name;
  final List<Token> tokens;

  List<Token> getTokens() => tokens;
}
