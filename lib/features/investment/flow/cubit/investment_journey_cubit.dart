import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/portfolio.dart';
import '../models/risk_assessment.dart';
import 'investment_journey_state.dart';

class InvestmentJourneyCubit extends Cubit<InvestmentJourneyState> {
  InvestmentJourneyCubit() : super(const InvestmentJourneyState());

  bool commitAssessment(RiskAssessment assessment) {
    if (!assessment.isValid) return false;
    final portfolio = state.portfolio;
    emit(
      InvestmentJourneyState(
        assessment: assessment,
        portfolio: portfolio != null && portfolio.supports(assessment.profile)
            ? portfolio
            : null,
      ),
    );
    return true;
  }

  bool commitPortfolio(Portfolio portfolio) {
    final assessment = state.assessment;
    if (assessment == null || !portfolio.supports(assessment.profile)) {
      return false;
    }
    emit(InvestmentJourneyState(assessment: assessment, portfolio: portfolio));
    return true;
  }
}
