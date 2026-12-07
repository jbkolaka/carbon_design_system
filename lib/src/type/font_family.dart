/// Dart port of `packages/type/fontFamily.ts`.
library;

const String mono = "'IBM Plex Mono', 'Menlo', 'DejaVu Sans Mono', 'Bitstream Vera Sans Mono', Courier, monospace";
const String sans = "'IBM Plex Sans', system-ui, -apple-system, BlinkMacSystemFont, '.SFNSText-Regular', sans-serif";
const String sansCondensed = "'IBM Plex Sans Condensed', 'Helvetica Neue', Arial, sans-serif";
const String sansHebrew = "'IBM Plex Sans Hebrew', 'Helvetica Hebrew', 'Arial Hebrew', sans-serif";
const String serif = "'IBM Plex Serif', 'Georgia', Times, serif";

const Map<String, String> fontFamilies = {
  'mono': mono,
  'sans': sans,
  'sansCondensed': sansCondensed,
  'sansHebrew': sansHebrew,
  'serif': serif,
};

String fontFamily(String name) {
  final value = fontFamilies[name];
  if (value == null) {
    throw ArgumentError('Unable to find font family: `$name`. Expected one of: ${fontFamilies.keys.join(', ')}');
  }
  return value;
}
