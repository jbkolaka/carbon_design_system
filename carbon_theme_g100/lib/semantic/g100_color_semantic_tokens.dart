import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_color_semantic_tokens.dart';
import 'package:carbon_theme_g100/semantic/g100_color_action_semantic_tokens.dart';
import 'package:carbon_theme_g100/semantic/g100_color_ai_semantic_tokens.dart';
import 'package:carbon_theme_g100/semantic/g100_color_always_semantic_tokens.dart';
import 'package:carbon_theme_g100/semantic/g100_color_bg_semantic_tokens.dart';
import 'package:carbon_theme_g100/semantic/g100_color_border_semantic_tokens.dart';
import 'package:carbon_theme_g100/semantic/g100_color_content_semantic_tokens.dart';
import 'package:carbon_theme_g100/semantic/g100_color_opacity_semantic_tokens.dart';
import 'package:carbon_theme_g100/semantic/g100_color_overlay_semantic_tokens.dart';
import 'package:carbon_theme_g100/semantic/g100_color_repository_semantic_tokens.dart';
import 'package:carbon_theme_g100/semantic/g100_color_surface_semantic_tokens.dart';

class G100ColorSemanticTokens extends CarbonColorSemanticTokens {
  const G100ColorSemanticTokens({
    G100ColorActionSemanticTokens actionColorTokens =
        const G100ColorActionSemanticTokens(),
    G100ColorAiSemanticTokens aiColorTokens =
        const G100ColorAiSemanticTokens(),
    G100ColorAlwaysSemanticTokens alwaysColorTokens =
        const G100ColorAlwaysSemanticTokens(),
    G100ColorBgSemanticTokens backgroundColorTokens =
        const G100ColorBgSemanticTokens(),
    G100ColorBorderSemanticTokens borderColorTokens =
        const G100ColorBorderSemanticTokens(),
    G100ColorContentSemanticTokens contentColorTokens =
        const G100ColorContentSemanticTokens(),
    G100ColorOpacitySemanticTokens opacityColorTokens =
        const G100ColorOpacitySemanticTokens(),
    G100ColorOverlaySemanticTokens overlayColorTokens =
        const G100ColorOverlaySemanticTokens(),
    G100ColorSurfaceSemanticTokens surfaceColorTokens =
        const G100ColorSurfaceSemanticTokens(),
    G100ColorRepositorySemanticTokens repositoryColorTokens =
        const G100ColorRepositorySemanticTokens(),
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
