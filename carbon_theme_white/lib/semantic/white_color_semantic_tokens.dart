import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_color_semantic_tokens.dart';
import 'package:carbon_theme_white/semantic/white_color_action_semantic_tokens.dart';
import 'package:carbon_theme_white/semantic/white_color_ai_semantic_tokens.dart';
import 'package:carbon_theme_white/semantic/white_color_always_semantic_tokens.dart';
import 'package:carbon_theme_white/semantic/white_color_bg_semantic_tokens.dart';
import 'package:carbon_theme_white/semantic/white_color_border_semantic_tokens.dart';
import 'package:carbon_theme_white/semantic/white_color_content_semantic_tokens.dart';
import 'package:carbon_theme_white/semantic/white_color_opacity_semantic_tokens.dart';
import 'package:carbon_theme_white/semantic/white_color_overlay_semantic_tokens.dart';
import 'package:carbon_theme_white/semantic/white_color_repository_semantic_tokens.dart';
import 'package:carbon_theme_white/semantic/white_color_surface_semantic_tokens.dart';

class WhiteColorSemanticTokens extends CarbonColorSemanticTokens {
  const WhiteColorSemanticTokens({
    WhiteColorActionSemanticTokens actionColorTokens =
        const WhiteColorActionSemanticTokens(),
    WhiteColorAiSemanticTokens aiColorTokens =
        const WhiteColorAiSemanticTokens(),
    WhiteColorAlwaysSemanticTokens alwaysColorTokens =
        const WhiteColorAlwaysSemanticTokens(),
    WhiteColorBgSemanticTokens backgroundColorTokens =
        const WhiteColorBgSemanticTokens(),
    WhiteColorBorderSemanticTokens borderColorTokens =
        const WhiteColorBorderSemanticTokens(),
    WhiteColorContentSemanticTokens contentColorTokens =
        const WhiteColorContentSemanticTokens(),
    WhiteColorOpacitySemanticTokens opacityColorTokens =
        const WhiteColorOpacitySemanticTokens(),
    WhiteColorOverlaySemanticTokens overlayColorTokens =
        const WhiteColorOverlaySemanticTokens(),
    WhiteColorSurfaceSemanticTokens surfaceColorTokens =
        const WhiteColorSurfaceSemanticTokens(),
    WhiteColorRepositorySemanticTokens repositoryColorTokens =
        const WhiteColorRepositorySemanticTokens(),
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
