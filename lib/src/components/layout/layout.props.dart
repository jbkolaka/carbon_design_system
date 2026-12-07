class CLayoutProps {
  const CLayoutProps({this.size = 'md', this.density = 'normal'});

  /// Layout size token name (xs/sm/md/lg/xl/2xl).
  final String size;

  /// Density hint (normal/condensed).
  final String density;
}
