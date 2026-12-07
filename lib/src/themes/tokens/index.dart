/// Dart port of `packages/themes/tokens/index.ts`.

library;
export 'token.dart';
export 'token_format.dart';
export 'token_group.dart';
export 'token_set.dart';

// Metadata stub (the TS source builds this from token groups).
class TokenMetadata {
  const TokenMetadata({required this.name, required this.type});
  final String name;
  final String type;
}

const List<TokenMetadata> v11Metadata = <TokenMetadata>[];
const List<TokenMetadata> v10Metadata = <TokenMetadata>[];

const unstableMetadata = {
  'v11': v11Metadata,
  'v10': v10Metadata,
};
