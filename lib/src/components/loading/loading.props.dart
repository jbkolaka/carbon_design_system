/// Props/config for [CLoading].
class CLoadingProps {
  const CLoadingProps({
    this.active = true,
    this.small = false,
    this.withOverlay = true,
    this.description = 'loading',
  });

  /// Whether the spinner is active.
  final bool active;

  /// Small spinner variant.
  final bool small;

  /// Whether to render the overlay backdrop.
  final bool withOverlay;

  /// Accessible label.
  final String description;
}
