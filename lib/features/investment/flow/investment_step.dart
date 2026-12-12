enum InvestmentStep {
  riskAssessment('investment/risk-assessment'),
  portfolioSelection('investment/portfolio-selection'),
  allocation('investment/allocation'),
  review('investment/review');

  const InvestmentStep(this.path);

  final String path;

  int get number => index + 1;
  double get progress => number / values.length;

  static InvestmentStep fromRouteName(String? name) {
    return values.firstWhere((step) => step.name == name);
  }
}
