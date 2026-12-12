import 'package:flutter_bloc/flutter_bloc.dart';

import '../../flow/models/risk_answers.dart';
import 'risk_assessment_state.dart';

class RiskAssessmentCubit extends Cubit<RiskAssessmentState> {
  RiskAssessmentCubit() : super(const RiskAssessmentState());

  void selectTimeHorizon(TimeHorizon value) {
    emit(state.copyWith(timeHorizon: value));
  }

  void selectFundsAccess(bool value) {
    emit(state.copyWith(needsAccessToFunds: value));
  }

  void selectFluctuationComfort(FluctuationComfort value) {
    emit(state.copyWith(fluctuationComfort: value));
  }

  void selectFallReaction(FallReaction value) {
    emit(state.copyWith(fallReaction: value));
  }
}
