import 'package:carbon_global_raw_tokens/border_raw_tokens.dart';
import 'package:carbon_global_raw_tokens/color_raw_tokens.dart';
import 'package:carbon_global_raw_tokens/dimension_raw_tokens.dart';
import 'package:carbon_global_raw_tokens/font_raw_tokens.dart';
import 'package:carbon_global_raw_tokens/grid_raw_tokens.dart';
import 'package:carbon_global_raw_tokens/motion_raw_tokens.dart';
import 'package:carbon_global_raw_tokens/opacity_raw_tokens.dart';
import 'package:flutter/animation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('carbon_global_raw_tokens exposes Carbon v11 raw values', () {
    expect(ColorRawTokens.blue60.toARGB32(), 0xff0f62fe);
    expect(ColorRawTokens.gray100.toARGB32(), 0xff161616);
    expect(ColorRawTokens.gray10.toARGB32(), 0xfff4f4f4);
    expect(DimensionRawTokens.spacing05, 16.0);
    expect(BorderRawTokens.borderRadius00, 0.0);
    expect(FontRawTokens.fontFamilySans, 'IBM Plex Sans');
    expect(GridRawTokens.gridMinWidthMedium, 672);
    expect(OpacityRawTokens.opacity120, 0.12);
  });

  test('motion tokens expose Carbon durations and easing curves', () {
    expect(durationFast01, const Duration(milliseconds: 70));
    expect(durationSlow02, const Duration(milliseconds: 700));
    expect(resolveEasing(EasingName.standard, EasingMode.productive), [
      0.2,
      0.0,
      0.38,
      0.9,
    ]);
    expect(motion(EasingName.entrance, EasingMode.expressive), isA<Cubic>());
    expect(
      resolveDuration(DurationName.moderate02),
      const Duration(milliseconds: 240),
    );
  });
}
