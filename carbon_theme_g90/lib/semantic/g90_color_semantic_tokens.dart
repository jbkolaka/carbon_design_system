import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_color_semantic_tokens.dart';
import 'package:carbon_theme_g90/semantic/g90_color_action_semantic_tokens.dart';
import 'package:carbon_theme_g90/semantic/g90_color_ai_semantic_tokens.dart';
import 'package:carbon_theme_g90/semantic/g90_color_always_semantic_tokens.dart';
import 'package:carbon_theme_g90/semantic/g90_color_bg_semantic_tokens.dart';
import 'package:carbon_theme_g90/semantic/g90_color_border_semantic_tokens.dart';
import 'package:carbon_theme_g90/semantic/g90_color_content_semantic_tokens.dart';
import 'package:carbon_theme_g90/semantic/g90_color_opacity_semantic_tokens.dart';
import 'package:carbon_theme_g90/semantic/g90_color_overlay_semantic_tokens.dart';
import 'package:carbon_theme_g90/semantic/g90_color_repository_semantic_tokens.dart';
import 'package:carbon_theme_g90/semantic/g90_color_surface_semantic_tokens.dart';

class G90ColorSemanticTokens extends CarbonColorSemanticTokens {
  const G90ColorSemanticTokens({
    G90ColorActionSemanticTokens actionColorTokens =
        const G90ColorActionSemanticTokens(),
    G90ColorAiSemanticTokens aiColorTokens =
        const G90ColorAiSemanticTokens(),
    G90ColorAlwaysSemanticTokens alwaysColorTokens =
        const G90ColorAlwaysSemanticTokens(),
    G90ColorBgSemanticTokens backgroundColorTokens =
        const G90ColorBgSemanticTokens(),
    G90ColorBorderSemanticTokens borderColorTokens =
        const G90ColorBorderSemanticTokens(),
    G90ColorContentSemanticTokens contentColorTokens =
        const G90ColorContentSemanticTokens(),
    G90ColorOpacitySemanticTokens opacityColorTokens =
        const G90ColorOpacitySemanticTokens(),
    G90ColorOverlaySemanticTokens overlayColorTokens =
        const G90ColorOverlaySemanticTokens(),
    G90ColorSurfaceSemanticTokens surfaceColorTokens =
        const G90ColorSurfaceSemanticTokens(),
    G90ColorRepositorySemanticTokens repositoryColorTokens =
        const G90ColorRepositorySemanticTokens(),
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
