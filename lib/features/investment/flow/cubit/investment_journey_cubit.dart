import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/risk_assessment.dart';
import 'investment_journey_state.dart';

class InvestmentJourneyCubit extends Cubit<InvestmentJourneyState> {
  InvestmentJourneyCubit() : super(const InvestmentJourneyState());

  bool commitAssessment(RiskAssessment assessment) {
    if (!assessment.isValid) return false;
    emit(InvestmentJourneyState(assessment: assessment));
    return true;
  }
}
