import '../flow/models/risk_answers.dart';
import '../flow/models/risk_profile.dart';

RiskProfile scoreRisk({
  required TimeHorizon timeHorizon,
  required FluctuationComfort fluctuationComfort,
  required FallReaction fallReaction,
}) {
  // These simple bands are for the example, not a real financial assessment.
  // Only the three main answers count; the access-to-funds answer adds no points.
  final total =
      timeHorizon.score + fluctuationComfort.score + fallReaction.score;
  return switch (total) {
    <= 2 => RiskProfile.cautious,
    <= 4 => RiskProfile.balanced,
    _ => RiskProfile.adventurous,
  };
}
