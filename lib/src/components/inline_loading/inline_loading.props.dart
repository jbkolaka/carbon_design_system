enum CInlineLoadingStatus { inactive, active, finished, error }

class CInlineLoadingProps {
  const CInlineLoadingProps({
    this.status = CInlineLoadingStatus.active,
    this.description,
    this.iconDescription,
  });

  final CInlineLoadingStatus status;
  final String? description;
  final String? iconDescription;
}
