import '../../flow/models/portfolio.dart';
import '../../flow/models/risk_profile.dart';

class PortfolioLoadException implements Exception {
  const PortfolioLoadException();
}

class FakePortfolioRepository {
  FakePortfolioRepository({
    this.delay = const Duration(milliseconds: 400),
    this.empty = const bool.fromEnvironment('EMPTY_PORTFOLIOS'),
    this.failFirstFetch = const bool.fromEnvironment(
      'FAIL_FIRST_PORTFOLIO_FETCH',
    ),
  });

  final Duration delay;
  final bool empty;
  final bool failFirstFetch;
  int _attempts = 0;

  Future<List<Portfolio>> fetch() async {
    final attempt = ++_attempts;
    // Simulate a request without a network. A new journey gets a new repository.
    // Try --dart-define=EMPTY_PORTFOLIOS=true or
    // --dart-define=FAIL_FIRST_PORTFOLIO_FETCH=true to see the other states.
    await Future<void>.delayed(delay);
    if (failFirstFetch && attempt == 1) throw const PortfolioLoadException();
    return empty ? const [] : _portfolios;
  }
}

// Fictional mixes give each profile two choices. Shared choices let a user keep
// a suitable portfolio after changing their risk answers.
final _portfolios = List<Portfolio>.unmodifiable([
  Portfolio(
    id: PortfolioId.steady,
    sampleMix: const AssetMix(shares: 20, bonds: 65, cash: 15),
    supportedProfiles: {RiskProfile.cautious},
  ),
  Portfolio(
    id: PortfolioId.steadyPlus,
    sampleMix: const AssetMix(shares: 40, bonds: 50, cash: 10),
    supportedProfiles: {RiskProfile.cautious, RiskProfile.balanced},
  ),
  Portfolio(
    id: PortfolioId.balancedGrowth,
    sampleMix: const AssetMix(shares: 65, bonds: 30, cash: 5),
    supportedProfiles: {RiskProfile.balanced, RiskProfile.adventurous},
  ),
  Portfolio(
    id: PortfolioId.growth,
    sampleMix: const AssetMix(shares: 85, bonds: 10, cash: 5),
    supportedProfiles: {RiskProfile.adventurous},
  ),
]);
