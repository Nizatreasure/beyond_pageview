import 'package:intl/intl.dart';

import '../../../l10n/generated/app_localizations.dart';
import 'models/portfolio.dart';
import 'models/risk_profile.dart';

final _pounds = NumberFormat.currency(locale: 'en_GB', symbol: '£');
String formatPence(int pence) => _pounds.format(pence / 100);

extension RiskProfileLabel on RiskProfile {
  String title(AppLocalizations l10n) => switch (this) {
    RiskProfile.cautious => l10n.cautiousProfile,
    RiskProfile.balanced => l10n.balancedProfile,
    RiskProfile.adventurous => l10n.adventurousProfile,
  };
}

extension PortfolioLabel on PortfolioId {
  String title(AppLocalizations l10n) => switch (this) {
    PortfolioId.steady => l10n.steadyPortfolio,
    PortfolioId.steadyPlus => l10n.steadyPlusPortfolio,
    PortfolioId.balancedGrowth => l10n.balancedGrowthPortfolio,
    PortfolioId.growth => l10n.growthPortfolio,
  };
}
