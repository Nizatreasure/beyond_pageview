import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/home/home_screen.dart';
import '../../features/investment/flow/investment_flow_shell.dart';
import '../../features/investment/flow/investment_step.dart';
import '../../features/investment/risk_assessment/cubit/risk_assessment_cubit.dart';
import '../../features/investment/risk_assessment/risk_assessment_screen.dart';

GoRouter createAppRouter() {
  final shellNavigatorKey = GlobalKey<NavigatorState>();

  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) => const HomeScreen(),
        routes: [
          // Nesting beneath Home keeps Home on the root stack during the journey.
          ShellRoute(
            navigatorKey: shellNavigatorKey,
            pageBuilder: (context, state, child) => NoTransitionPage<void>(
              key: state.pageKey,
              name: 'investmentFlow',
              child: InvestmentFlowShell(
                navigatorKey: shellNavigatorKey,
                step: InvestmentStep.fromRouteName(state.topRoute?.name),
                child: child,
              ),
            ),
            routes: [
              GoRoute(
                path: InvestmentStep.riskAssessment.path,
                name: InvestmentStep.riskAssessment.name,
                pageBuilder: (context, state) => NoTransitionPage<void>(
                  key: state.pageKey,
                  name: InvestmentStep.riskAssessment.name,
                  child: BlocProvider(
                    create: (_) => RiskAssessmentCubit(),
                    child: const RiskAssessmentScreen(),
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
