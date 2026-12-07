/// Dart port of `scss/utilities/_z-index.scss`.
library;

const Map<String, int> zIndexes = {
  'dropdown': 9100,
  'modal': 9000,
  'header': 8000,
  'overlay': 6000,
  'floating': 6000,
  'footer': 5000,
  'hidden': -1,
  'overflowHidden': -1,
};

int z(String layer) => zIndexes[layer] ?? 0;
