import '../models/portfolio.dart';
import '../models/risk_assessment.dart';

class InvestmentJourneyState {
  const InvestmentJourneyState({this.assessment, this.portfolio});

  final Portfolio? portfolio;
  final RiskAssessment? assessment;
}
