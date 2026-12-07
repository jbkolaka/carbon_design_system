import 'package:flutter/material.dart';

import 'themes.dart' as themes;

/// Semantic token bundle for the application themes.
///
/// Implements [ThemeExtension] so all tokens are accessible via:
/// ```dart
/// context.tokens.background
/// context.tokens.textPrimary
/// Theme.of(context).extension<AppThemeTokens>()!.layer01
/// ```
@immutable
class AppThemeTokens extends ThemeExtension<AppThemeTokens> {
  const AppThemeTokens({
    required this.name,
    required this.isDark,
    // Backgrounds
    required this.background,
    required this.backgroundActive,
    required this.backgroundHover,
    required this.backgroundSelected,
    required this.backgroundSelectedHover,
    required this.backgroundBrand,
    required this.backgroundInverse,
    required this.backgroundInverseHover,
    // Layers
    required this.layer01,
    required this.layer02,
    required this.layer03,
    required this.layerHover01,
    required this.layerHover02,
    required this.layerHover03,
    required this.layerActive01,
    required this.layerActive02,
    required this.layerActive03,
    required this.layerSelected01,
    required this.layerSelected02,
    required this.layerSelected03,
    required this.layerAccent01,
    required this.layerAccent02,
    required this.layerAccent03,
    required this.field01,
    required this.field02,
    required this.field03,
    required this.fieldHover01,
    required this.borderSubtle00,
    required this.borderSubtle01,
    required this.borderSubtle02,
    required this.borderSubtle03,
    required this.borderStrong01,
    required this.borderStrong02,
    required this.borderInteractive,
    required this.borderDisabled,
    required this.borderInverse,
    required this.textPrimary,
    required this.textSecondary,
    required this.textPlaceholder,
    required this.textOnColor,
    required this.textOnColorDisabled,
    required this.textHelper,
    required this.textError,
    required this.textInverse,
    required this.textDisabled,
    required this.buttonPrimary,
    required this.buttonPrimaryHover,
    required this.buttonPrimaryActive,
    required this.buttonSecondary,
    required this.buttonSecondaryHover,
    required this.buttonSecondaryActive,
    required this.buttonTertiary,
    required this.buttonDangerPrimary,
    required this.buttonDangerHover,
    required this.buttonDangerActive,
    required this.buttonDisabled,
    required this.supportError,
    required this.supportSuccess,
    required this.supportWarning,
    required this.supportInfo,
    required this.supportErrorInverse,
    required this.supportSuccessInverse,
    required this.supportWarningInverse,
    required this.supportInfoInverse,
    required this.focus,
    required this.focusInset,
    required this.focusInverse,
    required this.iconPrimary,
    required this.iconSecondary,
    required this.iconOnColor,
    required this.iconInteractive,
    required this.linkPrimary,
    required this.linkSecondary,
    required this.linkInverse,
    required this.interactive,
    required this.highlight,
    required this.overlay,
  });

  static Color _c(String hex) {
    var h = hex.trim();
    if (h.startsWith('rgba(')) {
      final parts = h.substring(5, h.length - 1).split(',').map((e) => e.trim()).toList();
      final r = int.parse(parts[0]);
      final g = int.parse(parts[1]);
      final b = int.parse(parts[2]);
      final a = (double.parse(parts[3]) * 255).round();
      return Color.fromARGB(a, r, g, b);
    }
    h = h.replaceFirst('#', '');
    if (h.length == 6) h = 'FF$h';
    return Color(int.parse(h, radix: 16));
  }

  static AppThemeTokens _fromMap(String name, bool isDark, Map<String, String> m) {
    Color g(String k, [String? fallback]) =>
        _c(m[k] ?? fallback ?? m['background'] ?? '#000000');
    return AppThemeTokens(
      name: name,
      isDark: isDark,
      background: g('background'),
      backgroundActive: g('background-active'),
      backgroundHover: g('background-hover'),
      backgroundSelected: g('background-selected'),
      backgroundSelectedHover: g('background-selected-hover'),
      backgroundBrand: g('background-brand'),
      backgroundInverse: g('background-inverse'),
      backgroundInverseHover: g('background-inverse-hover'),
      layer01: g('layer-01'),
      layer02: g('layer-02'),
      layer03: g('layer-03'),
      layerHover01: g('layer-hover-01'),
      layerHover02: g('layer-hover-02'),
      layerHover03: g('layer-hover-03'),
      layerActive01: g('layer-active-01'),
      layerActive02: g('layer-active-02'),
      layerActive03: g('layer-active-03'),
      layerSelected01: g('layer-selected-01'),
      layerSelected02: g('layer-selected-02'),
      layerSelected03: g('layer-selected-03'),
      layerAccent01: g('layer-accent-01', m['layer-selected-01']),
      layerAccent02: g('layer-accent-02', m['layer-selected-02']),
      layerAccent03: g('layer-accent-03', m['layer-selected-03']),
      field01: g('field-01'),
      field02: g('field-02'),
      field03: g('field-03', m['field-01']),
      fieldHover01: g('field-hover-01'),
      borderSubtle00: g('border-subtle-00'),
      borderSubtle01: g('border-subtle-01'),
      borderSubtle02: g('border-subtle-02'),
      borderSubtle03: g('border-subtle-03'),
      borderStrong01: g('border-strong-01'),
      borderStrong02: g('border-strong-02'),
      borderInteractive: g('border-interactive'),
      borderDisabled: g('border-disabled'),
      borderInverse: g('border-inverse'),
      textPrimary: g('text-primary'),
      textSecondary: g('text-secondary'),
      textPlaceholder: g('text-placeholder'),
      textOnColor: g('text-on-color'),
      textOnColorDisabled: g('text-on-color-disabled'),
      textHelper: g('text-helper'),
      textError: g('text-error'),
      textInverse: g('text-inverse'),
      textDisabled: g('text-disabled'),
      buttonPrimary: g('button-primary'),
      buttonPrimaryHover: g('button-primary-hover'),
      buttonPrimaryActive: g('button-primary-active'),
      buttonSecondary: g('button-secondary'),
      buttonSecondaryHover: g('button-secondary-hover'),
      buttonSecondaryActive: g('button-secondary-active'),
      buttonTertiary: g('button-tertiary'),
      buttonDangerPrimary: g('button-danger-primary'),
      buttonDangerHover: g('button-danger-hover'),
      buttonDangerActive: g('button-danger-active'),
      buttonDisabled: g('button-disabled'),
      supportError: g('support-error'),
      supportSuccess: g('support-success'),
      supportWarning: g('support-warning'),
      supportInfo: g('support-info'),
      supportErrorInverse: g('support-error-inverse'),
      supportSuccessInverse: g('support-success-inverse'),
      supportWarningInverse: g('support-warning-inverse'),
      supportInfoInverse: g('support-info-inverse'),
      focus: g('focus'),
      focusInset: g('focus-inset'),
      focusInverse: g('focus-inverse'),
      iconPrimary: g('icon-primary'),
      iconSecondary: g('icon-secondary'),
      iconOnColor: g('icon-on-color'),
      iconInteractive: g('icon-interactive'),
      linkPrimary: g('link-primary'),
      linkSecondary: g('link-secondary'),
      linkInverse: g('link-inverse'),
      interactive: g('interactive'),
      highlight: g('highlight'),
      overlay: g('overlay'),
    );
  }

  factory AppThemeTokens.white() => _fromMap('White', false, themes.white);
  factory AppThemeTokens.gray10() => _fromMap('Gray 10', false, themes.g10);
  factory AppThemeTokens.gray90() => _fromMap('Gray 90', true, themes.g90);
  factory AppThemeTokens.gray100() => _fromMap('Gray 100', true, themes.g100);

  final String name;
  final bool isDark;

  // Backgrounds
  final Color background;
  final Color backgroundActive;
  final Color backgroundHover;
  final Color backgroundSelected;
  final Color backgroundSelectedHover;
  final Color backgroundBrand;
  final Color backgroundInverse;
  final Color backgroundInverseHover;

  // Layers
  final Color layer01;
  final Color layer02;
  final Color layer03;
  final Color layerHover01;
  final Color layerHover02;
  final Color layerHover03;
  final Color layerActive01;
  final Color layerActive02;
  final Color layerActive03;
  final Color layerSelected01;
  final Color layerSelected02;
  final Color layerSelected03;
  final Color layerAccent01;
  final Color layerAccent02;
  final Color layerAccent03;

  // Fields
  final Color field01;
  final Color field02;
  final Color field03;
  final Color fieldHover01;

  // Borders
  final Color borderSubtle00;
  final Color borderSubtle01;
  final Color borderSubtle02;
  final Color borderSubtle03;
  final Color borderStrong01;
  final Color borderStrong02;
  final Color borderInteractive;
  final Color borderDisabled;
  final Color borderInverse;

  // Text
  final Color textPrimary;
  final Color textSecondary;
  final Color textPlaceholder;
  final Color textOnColor;
  final Color textOnColorDisabled;
  final Color textHelper;
  final Color textError;
  final Color textInverse;
  final Color textDisabled;

  // Buttons
  final Color buttonPrimary;
  final Color buttonPrimaryHover;
  final Color buttonPrimaryActive;
  final Color buttonSecondary;
  final Color buttonSecondaryHover;
  final Color buttonSecondaryActive;
  final Color buttonTertiary;
  final Color buttonDangerPrimary;
  final Color buttonDangerHover;
  final Color buttonDangerActive;
  final Color buttonDisabled;

  // Support
  final Color supportError;
  final Color supportSuccess;
  final Color supportWarning;
  final Color supportInfo;
  final Color supportErrorInverse;
  final Color supportSuccessInverse;
  final Color supportWarningInverse;
  final Color supportInfoInverse;

  // Focus
  final Color focus;
  final Color focusInset;
  final Color focusInverse;

  // Icons
  final Color iconPrimary;
  final Color iconSecondary;
  final Color iconOnColor;
  final Color iconInteractive;

  // Links
  final Color linkPrimary;
  final Color linkSecondary;
  final Color linkInverse;

  // Interactive
  final Color interactive;
  final Color highlight;
  final Color overlay;

  @override
  AppThemeTokens copyWith({
    String? name,
    bool? isDark,
    Color? background,
    Color? textPrimary,
  }) {
    return AppThemeTokens(
      name: name ?? this.name,
      isDark: isDark ?? this.isDark,
      background: background ?? this.background,
      backgroundActive: backgroundActive,
      backgroundHover: backgroundHover,
      backgroundSelected: backgroundSelected,
      backgroundSelectedHover: backgroundSelectedHover,
      backgroundBrand: backgroundBrand,
      backgroundInverse: backgroundInverse,
      backgroundInverseHover: backgroundInverseHover,
      layer01: layer01,
      layer02: layer02,
      layer03: layer03,
      layerHover01: layerHover01,
      layerHover02: layerHover02,
      layerHover03: layerHover03,
      layerActive01: layerActive01,
      layerActive02: layerActive02,
      layerActive03: layerActive03,
      layerSelected01: layerSelected01,
      layerSelected02: layerSelected02,
      layerSelected03: layerSelected03,
      layerAccent01: layerAccent01,
      layerAccent02: layerAccent02,
      layerAccent03: layerAccent03,
      field01: field01,
      field02: field02,
      field03: field03,
      fieldHover01: fieldHover01,
      borderSubtle00: borderSubtle00,
      borderSubtle01: borderSubtle01,
      borderSubtle02: borderSubtle02,
      borderSubtle03: borderSubtle03,
      borderStrong01: borderStrong01,
      borderStrong02: borderStrong02,
      borderInteractive: borderInteractive,
      borderDisabled: borderDisabled,
      borderInverse: borderInverse,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary,
      textPlaceholder: textPlaceholder,
      textOnColor: textOnColor,
      textOnColorDisabled: textOnColorDisabled,
      textHelper: textHelper,
      textError: textError,
      textInverse: textInverse,
      textDisabled: textDisabled,
      buttonPrimary: buttonPrimary,
      buttonPrimaryHover: buttonPrimaryHover,
      buttonPrimaryActive: buttonPrimaryActive,
      buttonSecondary: buttonSecondary,
      buttonSecondaryHover: buttonSecondaryHover,
      buttonSecondaryActive: buttonSecondaryActive,
      buttonTertiary: buttonTertiary,
      buttonDangerPrimary: buttonDangerPrimary,
      buttonDangerHover: buttonDangerHover,
      buttonDangerActive: buttonDangerActive,
      buttonDisabled: buttonDisabled,
      supportError: supportError,
      supportSuccess: supportSuccess,
      supportWarning: supportWarning,
      supportInfo: supportInfo,
      supportErrorInverse: supportErrorInverse,
      supportSuccessInverse: supportSuccessInverse,
      supportWarningInverse: supportWarningInverse,
      supportInfoInverse: supportInfoInverse,
      focus: focus,
      focusInset: focusInset,
      focusInverse: focusInverse,
      iconPrimary: iconPrimary,
      iconSecondary: iconSecondary,
      iconOnColor: iconOnColor,
      iconInteractive: iconInteractive,
      linkPrimary: linkPrimary,
      linkSecondary: linkSecondary,
      linkInverse: linkInverse,
      interactive: interactive,
      highlight: highlight,
      overlay: overlay,
    );
  }

  @override
  AppThemeTokens lerp(ThemeExtension<AppThemeTokens>? other, double t) {
    if (other is! AppThemeTokens) return this;
    if (t < 0.5) return this;
    return other;
  }
}

extension AppThemeTokensContextExtension on BuildContext {
  AppThemeTokens get tokens => Theme.of(this).extension<AppThemeTokens>()!;
}
