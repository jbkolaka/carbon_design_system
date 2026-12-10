import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_color_semantic_tokens.dart';
import 'package:carbon_theme_g10/semantic/g10_color_action_semantic_tokens.dart';
import 'package:carbon_theme_g10/semantic/g10_color_ai_semantic_tokens.dart';
import 'package:carbon_theme_g10/semantic/g10_color_always_semantic_tokens.dart';
import 'package:carbon_theme_g10/semantic/g10_color_bg_semantic_tokens.dart';
import 'package:carbon_theme_g10/semantic/g10_color_border_semantic_tokens.dart';
import 'package:carbon_theme_g10/semantic/g10_color_content_semantic_tokens.dart';
import 'package:carbon_theme_g10/semantic/g10_color_opacity_semantic_tokens.dart';
import 'package:carbon_theme_g10/semantic/g10_color_overlay_semantic_tokens.dart';
import 'package:carbon_theme_g10/semantic/g10_color_repository_semantic_tokens.dart';
import 'package:carbon_theme_g10/semantic/g10_color_surface_semantic_tokens.dart';

class G10ColorSemanticTokens extends CarbonColorSemanticTokens {
  const G10ColorSemanticTokens({
    G10ColorActionSemanticTokens actionColorTokens =
        const G10ColorActionSemanticTokens(),
    G10ColorAiSemanticTokens aiColorTokens =
        const G10ColorAiSemanticTokens(),
    G10ColorAlwaysSemanticTokens alwaysColorTokens =
        const G10ColorAlwaysSemanticTokens(),
    G10ColorBgSemanticTokens backgroundColorTokens =
        const G10ColorBgSemanticTokens(),
    G10ColorBorderSemanticTokens borderColorTokens =
        const G10ColorBorderSemanticTokens(),
    G10ColorContentSemanticTokens contentColorTokens =
        const G10ColorContentSemanticTokens(),
    G10ColorOpacitySemanticTokens opacityColorTokens =
        const G10ColorOpacitySemanticTokens(),
    G10ColorOverlaySemanticTokens overlayColorTokens =
        const G10ColorOverlaySemanticTokens(),
    G10ColorSurfaceSemanticTokens surfaceColorTokens =
        const G10ColorSurfaceSemanticTokens(),
    G10ColorRepositorySemanticTokens repositoryColorTokens =
        const G10ColorRepositorySemanticTokens(),
  }) : super(
         actionColorTokens: actionColorTokens,
         aiColorTokens: aiColorTokens,
         alwaysColorTokens: alwaysColorTokens,
         backgroundColorTokens: backgroundColorTokens,
         borderColorTokens: borderColorTokens,
         contentColorTokens: contentColorTokens,
         opacityColorTokens: opacityColorTokens,
         overlayColorTokens: overlayColorTokens,
         surfaceColorTokens: surfaceColorTokens,
         repositoryColorTokens: repositoryColorTokens,
       );
}
