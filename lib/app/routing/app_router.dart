import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/home/home_screen.dart';
import '../../features/investment/flow/cubit/investment_journey_cubit.dart';
import '../../features/investment/flow/investment_flow_shell.dart';
import '../../features/investment/flow/investment_step.dart';
import '../../features/investment/investment_allocation/cubit/investment_allocation_cubit.dart';
import '../../features/investment/investment_allocation/investment_allocation_screen.dart';
import '../../features/investment/portfolio_selection/cubit/portfolio_selection_cubit.dart';
import '../../features/investment/portfolio_selection/data/fake_portfolio_repository.dart';
import '../../features/investment/portfolio_selection/portfolio_selection_screen.dart';
import '../../features/investment/risk_assessment/cubit/risk_assessment_cubit.dart';
import '../../features/investment/risk_assessment/risk_assessment_screen.dart';
import '../../features/investment/review/cubit/investment_review_cubit.dart';
import '../../features/investment/review/investment_review_screen.dart';
import 'flow_transitions.dart';

GoRouter createAppRouter() {
  return GoRouter(
    initialLocation: '/',
    overridePlatformDefaultLocation: true,
    routes: [
      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) => const HomeScreen(),
        routes: [
          // Nesting beneath Home keeps Home on the root stack during the journey.
          ShellRoute(
            // Both providers live until the user leaves the shell.
            pageBuilder: (context, state, child) => NoTransitionPage<void>(
              key: state.pageKey,
              name: 'investmentFlow',
              child: RepositoryProvider(
                create: (_) => FakePortfolioRepository(),
                child: BlocProvider(
                  create: (_) => InvestmentJourneyCubit(),
                  child: InvestmentFlowShell(
                    step: InvestmentStep.fromRouteName(state.topRoute?.name),
                    child: child,
                  ),
                ),
              ),
            ),
            routes: [
              GoRoute(
                path: InvestmentStep.riskAssessment.path,
                name: InvestmentStep.riskAssessment.name,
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
                path: InvestmentStep.portfolioSelection.path,
                name: InvestmentStep.portfolioSelection.name,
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
                path: InvestmentStep.allocation.path,
                name: InvestmentStep.allocation.name,
                pageBuilder: (context, state) => flowPage(
                  context,
                  state,
                  child: BlocProvider(
                    create: (context) {
                      final journey = context
                          .read<InvestmentJourneyCubit>()
                          .state;
                      final saved = journey.configuration;
                      return InvestmentAllocationCubit(
                        saved?.mix ?? journey.portfolio!.sampleMix,
                        amountPence: saved?.amountPence,
                      );
                    },
                    child: const InvestmentAllocationScreen(),
                  ),
                ),
              ),
              GoRoute(
                path: InvestmentStep.review.path,
                name: InvestmentStep.review.name,
                pageBuilder: (context, state) => flowPage(
                  context,
                  state,
                  child: BlocProvider(
                    create: (_) => InvestmentReviewCubit(),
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
