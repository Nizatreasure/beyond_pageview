import '../../../app/routing/app_route.dart';
import '../../../app/routing/journey.dart';
import '../../../l10n/generated/app_localizations.dart';

const investmentJourney = Journey(
  name: 'Investment Journey',
  steps: [
    AppRoute.riskAssessment,
    AppRoute.portfolioSelection,
    AppRoute.allocation,
    AppRoute.review,
  ],
  successRoute: AppRoute.investmentSuccess,
);

extension InvestmentJourneyTitle on AppRoute {
  String investmentTitle(AppLocalizations l10n) => switch (this) {
    AppRoute.riskAssessment => l10n.riskAssessmentTitle,
    AppRoute.portfolioSelection => l10n.portfolioSelectionTitle,
    AppRoute.allocation => l10n.allocationTitle,
    AppRoute.review => l10n.reviewTitle,
    _ => throw ArgumentError('$name is not an investment step'),
  };
}
