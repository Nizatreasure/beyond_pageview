import '../../flow/models/risk_profile.dart';
import '../risk_scoring.dart';

class RiskAssessmentState {
  const RiskAssessmentState({
    this.timeHorizon,
    this.needsAccessToFunds,
    this.fluctuationComfort,
    this.fallReaction,
  });

  final TimeHorizon? timeHorizon;
  final bool? needsAccessToFunds;
  final FluctuationComfort? fluctuationComfort;
  final FallReaction? fallReaction;

  bool get requiresFundsAnswer => timeHorizon == TimeHorizon.underThreeYears;

  bool get isComplete =>
      timeHorizon != null &&
      fluctuationComfort != null &&
      fallReaction != null &&
      (!requiresFundsAnswer || needsAccessToFunds != null);

  RiskProfile? get profile => isComplete
      ? scoreRisk(
          timeHorizon: timeHorizon!,
          fluctuationComfort: fluctuationComfort!,
          fallReaction: fallReaction!,
        )
      : null;

  RiskAssessmentState copyWith({
    TimeHorizon? timeHorizon,
    bool? needsAccessToFunds,
    FluctuationComfort? fluctuationComfort,
    FallReaction? fallReaction,
  }) {
    final horizon = timeHorizon ?? this.timeHorizon;
    return RiskAssessmentState(
      timeHorizon: horizon,
      // A hidden answer must not return if the user changes back to a short term.
      needsAccessToFunds: horizon == TimeHorizon.underThreeYears
          ? needsAccessToFunds ?? this.needsAccessToFunds
          : null,
      fluctuationComfort: fluctuationComfort ?? this.fluctuationComfort,
      fallReaction: fallReaction ?? this.fallReaction,
    );
  }
}
