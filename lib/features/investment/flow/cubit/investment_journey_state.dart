import '../../investment_allocation/cubit/investment_allocation_state.dart';
import '../models/investment_configuration.dart';
import '../models/portfolio.dart';
import '../models/risk_assessment.dart';

class InvestmentJourneyState {
  const InvestmentJourneyState({
    this.assessment,
    this.portfolio,
    this.configuration,
    this.allocationDraft,
  });

  final InvestmentAllocationState? allocationDraft;
  final InvestmentConfiguration? configuration;
  final Portfolio? portfolio;
  final RiskAssessment? assessment;
}
