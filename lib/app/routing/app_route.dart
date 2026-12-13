enum AppRoute {
  home(name: 'home', path: '/', analyticsName: 'Home'),
  riskAssessment(
    name: 'riskAssessment',
    path: 'investment/risk-assessment',
    analyticsName: 'Risk Assessment',
  ),
  portfolioSelection(
    name: 'portfolioSelection',
    path: 'investment/portfolio-selection',
    analyticsName: 'Portfolio Selection',
  ),
  allocation(
    name: 'allocation',
    path: 'investment/allocation',
    analyticsName: 'Investment Allocation',
  ),
  review(name: 'review', path: 'investment/review', analyticsName: 'Review'),
  investmentSuccess(
    name: 'investmentSuccess',
    path: 'investment/success',
    analyticsName: 'Success',
  );

  const AppRoute({required this.name, required this.path, this.analyticsName});

  final String name;
  final String path;
  final String? analyticsName;

  static AppRoute? fromName(String? name) {
    return values.where((route) => route.name == name).firstOrNull;
  }
}
