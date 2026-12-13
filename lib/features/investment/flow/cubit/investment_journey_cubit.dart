import 'package:flutter_bloc/flutter_bloc.dart';

import '../../investment_allocation/cubit/investment_allocation_state.dart';
import '../models/investment_configuration.dart';
import '../models/portfolio.dart';
import '../models/risk_assessment.dart';
import 'investment_journey_state.dart';

class InvestmentJourneyCubit extends Cubit<InvestmentJourneyState> {
  InvestmentJourneyCubit() : super(const InvestmentJourneyState());

  bool commitAssessment(RiskAssessment assessment) {
    if (!assessment.isValid) return false;
    final portfolio = state.portfolio;
    final compatible = portfolio?.supports(assessment.profile) ?? false;
    emit(
      InvestmentJourneyState(
        assessment: assessment,
        portfolio: compatible ? portfolio : null,
        allocationDraft: compatible ? state.allocationDraft : null,
        configuration: compatible ? state.configuration : null,
      ),
    );
    return true;
  }

  bool commitPortfolio(Portfolio portfolio) {
    final assessment = state.assessment;
    if (assessment == null || !portfolio.supports(assessment.profile)) {
      return false;
    }
    final samePortfolio = state.portfolio?.id == portfolio.id;
    emit(
      InvestmentJourneyState(
        assessment: assessment,
        portfolio: portfolio,
        allocationDraft: samePortfolio ? state.allocationDraft : null,
        configuration: samePortfolio ? state.configuration : null,
      ),
    );
    return true;
  }

  // Keep unfinished text when Back removes the allocation page.
  void saveAllocationDraft(InvestmentAllocationState draft) {
    emit(
      InvestmentJourneyState(
        assessment: state.assessment,
        portfolio: state.portfolio,
        allocationDraft: draft,
      ),
    );
  }

  bool commitAllocation(InvestmentConfiguration configuration) {
    if (state.portfolio == null) return false;
    emit(
      InvestmentJourneyState(
        assessment: state.assessment,
        portfolio: state.portfolio,
        allocationDraft: state.allocationDraft,
        configuration: configuration,
      ),
    );
    return true;
  }
}
