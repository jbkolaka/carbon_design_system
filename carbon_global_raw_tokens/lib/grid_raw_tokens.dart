//
// Software Name: Carbon Design System Flutter
// SPDX-License-Identifier: Apache-2.0
//
// Carbon global raw tokens v11 (16-Column Grid & Breakpoints)
//

import 'package:carbon_global_raw_tokens/dimension_raw_tokens.dart';

class GridRawTokens {
  // Carbon grid column counts
  static const gridColumnCount100 = 1;
  static const gridColumnCount200 = 2;
  static const gridColumnCount400 = 4; // sm
  static const gridColumnCount600 = 6;
  static const gridColumnCount800 = 8; // md
  static const gridColumnCount1000 = 10;
  static const gridColumnCount1200 = 12;
  static const gridColumnCount1600 = 16; // lg, xlg, max

  // Carbon breakpoints: sm (320), md (672), lg (1056), xlg (1312), max (1584)
  static const gridMinWidthExtraCompact = 320;
  static const gridMaxWidthExtraCompact = 389;
  static const gridMinWidthCompact = 390;
  static const gridMaxWidthCompact = 671;
  static const gridMinWidthMedium = 672;
  static const gridMaxWidthMedium = 1055;
  static const gridMinWidthLarge = 1056;
  static const gridMaxWidthLarge = 1311;
  static const gridMinWidthExtraLarge = 1312;
  static const gridMaxWidthExtraLarge = 1584;

  // Carbon grid gutters & margins
  static const gridColumnGap10 = DimensionRawTokens.dimensionBase * 0.25; // 1px
  static const gridColumnGap100 = DimensionRawTokens.spacing03; // 8px
  static const gridColumnGap200 = DimensionRawTokens.spacing05; // 16px (condensed)
  static const gridColumnGap300 = DimensionRawTokens.dimension250; // 20px
  static const gridColumnGap400 = DimensionRawTokens.spacing06; // 24px
  static const gridColumnGap600 = DimensionRawTokens.spacing07; // 32px (wide)
  static const gridColumnGap800 = DimensionRawTokens.spacing08; // 40px

  static const gridMargin100 = DimensionRawTokens.spacing05; // 16px
  static const gridMargin300 = DimensionRawTokens.spacing06; // 24px
  static const gridMargin400 = DimensionRawTokens.dimension350; // 28px
  static const gridMargin500 = DimensionRawTokens.spacing07; // 32px
  static const gridMargin600 = DimensionRawTokens.dimension450; // 36px
  static const gridMargin700 = DimensionRawTokens.spacing08; // 40px
  static const gridMargin1000 = DimensionRawTokens.dimension650; // 52px
  static const gridMargin1100 = DimensionRawTokens.dimension700; // 56px
  static const gridMargin1700 = DimensionRawTokens.spacing11; // 80px
  static const gridMargin2500 = DimensionRawTokens.dimension1400; // 112px
}
