import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../analytics/analytics_observer.dart';
import '../analytics/analytics_service.dart';
import '../../features/investment/flow/investment_journey.dart';
import 'app_route.dart';
import '../../features/home/home_screen.dart';
import '../../features/investment/flow/cubit/investment_journey_cubit.dart';
import '../../features/investment/flow/investment_flow_shell.dart';
import '../../features/investment/investment_allocation/cubit/investment_allocation_cubit.dart';
import '../../features/investment/investment_allocation/investment_allocation_screen.dart';
import '../../features/investment/portfolio_selection/cubit/portfolio_selection_cubit.dart';
import '../../features/investment/portfolio_selection/data/fake_portfolio_repository.dart';
import '../../features/investment/portfolio_selection/portfolio_selection_screen.dart';
import '../../features/investment/risk_assessment/cubit/risk_assessment_cubit.dart';
import '../../features/investment/risk_assessment/risk_assessment_screen.dart';
import '../../features/investment/review/cubit/investment_review_cubit.dart';
import '../../features/investment/review/investment_review_screen.dart';
import '../../features/investment/review/data/fake_submission_repository.dart';
import '../../features/investment/review/investment_success_screen.dart';
import 'flow_transitions.dart';

GoRouter createAppRouter() {
  return GoRouter(
    initialLocation: AppRoute.home.path,
    overridePlatformDefaultLocation: true,
    // ShellRoute also forwards its step changes to this observer.
    observers: [
      AnalyticsObserver(
        analytics: AnalyticsService(),
        journeys: const [investmentJourney],
      ),
    ],
    routes: [
      GoRoute(
        path: AppRoute.home.path,
        name: AppRoute.home.name,
        builder: (context, state) => const HomeScreen(),
        routes: [
          // Replacing the shell removes all four steps from the Back stack.
          GoRoute(
            path: AppRoute.investmentSuccess.path,
            name: AppRoute.investmentSuccess.name,
            builder: (context, state) => const InvestmentSuccessScreen(),
          ),
          // Nesting beneath Home keeps Home on the root stack during the journey.
          ShellRoute(
            // Both providers live until the user leaves the shell.
            pageBuilder: (context, state, child) => NoTransitionPage<void>(
              key: state.pageKey,
              child: MultiRepositoryProvider(
                providers: [
                  RepositoryProvider(create: (_) => FakePortfolioRepository()),
                  RepositoryProvider(create: (_) => FakeSubmissionRepository()),
                ],
                child: BlocProvider(
                  create: (_) => InvestmentJourneyCubit(),
                  child: InvestmentFlowShell(
                    step: AppRoute.fromName(state.topRoute?.name)!,
                    child: child,
                  ),
                ),
              ),
            ),
            routes: [
              GoRoute(
                path: AppRoute.riskAssessment.path,
                name: AppRoute.riskAssessment.name,
                pageBuilder: (context, state) => flowPage(
                  context,
                  state,
                  child: BlocProvider(
                    create: (_) => RiskAssessmentCubit(),
                    child: const RiskAssessmentScreen(),
                  ),
                ),
              ),
              GoRoute(
                path: AppRoute.portfolioSelection.path,
                name: AppRoute.portfolioSelection.name,
                pageBuilder: (context, state) => flowPage(
                  context,
                  state,
                  child: BlocProvider(
                    create: (context) {
                      final journey = context.read<InvestmentJourneyCubit>();
                      return PortfolioSelectionCubit(
                        repository: context.read<FakePortfolioRepository>(),
                        profile: journey.state.assessment!.profile,
                        initialChoice: journey.state.portfolio?.id,
                      )..load();
                    },
                    child: const PortfolioSelectionScreen(),
                  ),
                ),
              ),
              GoRoute(
                path: AppRoute.allocation.path,
                name: AppRoute.allocation.name,
                pageBuilder: (context, state) => flowPage(
                  context,
                  state,
                  child: BlocProvider(
                    create: (context) {
                      final journey = context
                          .read<InvestmentJourneyCubit>()
                          .state;
                      return InvestmentAllocationCubit(
                        journey.portfolio!.sampleMix,
                        draft: journey.allocationDraft,
                      );
                    },
                    child: const InvestmentAllocationScreen(),
                  ),
                ),
              ),
              GoRoute(
                path: AppRoute.review.path,
                name: AppRoute.review.name,
                pageBuilder: (context, state) => flowPage(
                  context,
                  state,
                  child: BlocProvider(
                    create: (context) => InvestmentReviewCubit(
                      context.read<FakeSubmissionRepository>(),
                    ),
                    child: const InvestmentReviewScreen(),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
