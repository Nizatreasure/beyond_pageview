import '../flow/models/risk_profile.dart';

enum TimeHorizon {
  underThreeYears(0),
  threeToFiveYears(1),
  overFiveYears(2);

  const TimeHorizon(this.score);

  final int score;
}

enum FluctuationComfort {
  smallChanges(0),
  someChanges(1),
  largeChanges(2);

  const FluctuationComfort(this.score);

  final int score;
}

enum FallReaction {
  sell(0),
  wait(1),
  investMore(2);

  const FallReaction(this.score);

  final int score;
}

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
