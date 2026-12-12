import '../models/investment_configuration.dart';
import '../models/portfolio.dart';
import '../models/risk_assessment.dart';

class InvestmentJourneyState {
  const InvestmentJourneyState({
    this.assessment,
    this.portfolio,
    this.configuration,
  });

  final InvestmentConfiguration? configuration;
  final Portfolio? portfolio;
  final RiskAssessment? assessment;
}
