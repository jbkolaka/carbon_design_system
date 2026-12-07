enum CCodeSnippetType { single, multi, inline }

class CCodeSnippetProps {
  const CCodeSnippetProps({
    required this.code,
    this.type = CCodeSnippetType.single,
    this.ariaLabel = 'Copy to clipboard',
    this.feedback = 'Copied!',
    this.hideCopyButton = false,
    this.wrapText = false,
    this.minCollapsedRows = 3,
    this.maxCollapsedRows = 15,
    this.showMoreText = 'Show more',
    this.showLessText = 'Show less',
  });

  final String code;
  final CCodeSnippetType type;
  final String ariaLabel;
  final String feedback;
  final bool hideCopyButton;
  final bool wrapText;
  final int minCollapsedRows;
  final int maxCollapsedRows;
  final String showMoreText;
  final String showLessText;
}
