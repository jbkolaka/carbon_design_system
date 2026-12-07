/// Dart port of Carbon size/container/icon tokens.
library;

// Container sizes
const double container01 = 24; // 1.5rem
const double container02 = 32; // 2rem
const double container03 = 40; // 2.5rem
const double container04 = 48; // 3rem
const double container05 = 64; // 4rem
const List<double> container = [container01, container02, container03, container04, container05];

// Icon sizes
const double iconSize01 = 16; // 1rem
const double iconSize02 = 20; // 1.25rem
const List<double> iconSize = [iconSize01, iconSize02];

// Component sizes
const double sizeXs = 24;
const double sizeSm = 32;
const double sizeMd = 40;
const double sizeLg = 48;
const double sizeXl = 64;
const double size2xl = 80;

const double sizeXSmall = sizeXs;
const double sizeSmall = sizeSm;
const double sizeMedium = sizeMd;
const double sizeLarge = sizeLg;
const double sizeXLarge = sizeXl;
const double size2XLarge = size2xl;

enum SizeName { xSmall, small, medium, large, xLarge, size2XLarge }

const Map<SizeName, double> sizes = {
  SizeName.xSmall: sizeXSmall,
  SizeName.small: sizeSmall,
  SizeName.medium: sizeMedium,
  SizeName.large: sizeLarge,
  SizeName.xLarge: sizeXLarge,
  SizeName.size2XLarge: size2XLarge,
};
