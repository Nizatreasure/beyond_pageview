enum AppRoute {
  home(name: 'home', path: '/'),
  riskAssessment(name: 'riskAssessment', path: 'investment/risk-assessment'),
  portfolioSelection(
    name: 'portfolioSelection',
    path: 'investment/portfolio-selection',
  ),
  allocation(name: 'allocation', path: 'investment/allocation'),
  review(name: 'review', path: 'investment/review'),
  investmentSuccess(name: 'investmentSuccess', path: 'investment/success');

  const AppRoute({required this.name, required this.path});

  final String name;
  final String path;

  static AppRoute? fromName(String? name) {
    for (final route in values) {
      if (route.name == name) return route;
    }
    return null;
  }
}
