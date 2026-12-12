import '../../risk_assessment/risk_scoring.dart';
import 'risk_answers.dart';
import 'risk_profile.dart';

class RiskAssessment {
  const RiskAssessment({
    required this.timeHorizon,
    required this.fluctuationComfort,
    required this.fallReaction,
    this.needsAccessToFunds,
  });

  final TimeHorizon timeHorizon;
  final FluctuationComfort fluctuationComfort;
  final FallReaction fallReaction;
  final bool? needsAccessToFunds;

  bool get isValid =>
      timeHorizon != TimeHorizon.underThreeYears || needsAccessToFunds != null;

  RiskProfile get profile => scoreRisk(
    timeHorizon: timeHorizon,
    fluctuationComfort: fluctuationComfort,
    fallReaction: fallReaction,
  );
}
