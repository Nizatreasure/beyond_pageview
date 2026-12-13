import '../../../l10n/generated/app_localizations.dart';

enum InvestmentStep {
  riskAssessment('investment/risk-assessment'),
  portfolioSelection('investment/portfolio-selection'),
  allocation('investment/allocation'),
  review('investment/review');

  const InvestmentStep(this.path);

  final String path;

  int get number => index + 1;
  double get progress => number / values.length;

  String title(AppLocalizations l10n) => switch (this) {
    riskAssessment => l10n.riskAssessmentTitle,
    portfolioSelection => l10n.portfolioSelectionTitle,
    allocation => l10n.allocationTitle,
    review => l10n.reviewTitle,
  };

  static InvestmentStep fromRouteName(String? name) {
    return values.firstWhere((step) => step.name == name);
  }
}
