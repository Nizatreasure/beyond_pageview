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
