import 'package:flutter_bloc/flutter_bloc.dart';

import '../../flow/models/portfolio.dart';
import '../../flow/models/risk_profile.dart';
import '../data/fake_portfolio_repository.dart';
import 'portfolio_selection_state.dart';

class PortfolioSelectionCubit extends Cubit<PortfolioSelectionState> {
  PortfolioSelectionCubit({
    required this.repository,
    required this.profile,
    this.initialChoice,
  }) : super(PortfolioSelectionState());

  final FakePortfolioRepository repository;
  final RiskProfile profile;
  final PortfolioId? initialChoice;

  Future<void> load() async {
    if (isClosed || state.status == PortfolioLoadStatus.loading) return;
    emit(PortfolioSelectionState(status: PortfolioLoadStatus.loading));
    try {
      final all = await repository.fetch();
      if (isClosed) return;
      final eligible = all.where((item) => item.supports(profile)).toList();
      emit(
        PortfolioSelectionState(
          status: PortfolioLoadStatus.ready,
          portfolios: eligible,
          selected: eligible
              .where((item) => item.id == initialChoice)
              .firstOrNull,
        ),
      );
    } on PortfolioLoadException {
      if (!isClosed) {
        emit(PortfolioSelectionState(status: PortfolioLoadStatus.failure));
      }
    }
  }

  void select(Portfolio portfolio) {
    if (!state.portfolios.contains(portfolio)) return;
    emit(
      PortfolioSelectionState(
        status: PortfolioLoadStatus.ready,
        portfolios: state.portfolios,
        selected: portfolio,
      ),
    );
  }
}
