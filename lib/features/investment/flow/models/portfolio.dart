import 'risk_profile.dart';

enum PortfolioId { steady, steadyPlus, balancedGrowth, growth }

class AssetMix {
  const AssetMix({
    required this.shares,
    required this.bonds,
    required this.cash,
  }) : assert(shares >= 0 && shares <= 100),
       assert(bonds >= 0 && bonds <= 100),
       assert(cash >= 0 && cash <= 100),
       assert(shares + bonds + cash == 100);

  final int shares;
  final int bonds;
  final int cash;
}

class Portfolio {
  Portfolio({
    required this.id,
    required this.sampleMix,
    required Set<RiskProfile> supportedProfiles,
  }) : supportedProfiles = Set.unmodifiable(supportedProfiles);

  final PortfolioId id;
  final AssetMix sampleMix;
  final Set<RiskProfile> supportedProfiles;

  bool supports(RiskProfile profile) => supportedProfiles.contains(profile);
}
