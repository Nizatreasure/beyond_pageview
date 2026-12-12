import '../../flow/models/portfolio.dart';

enum PortfolioLoadStatus { initial, loading, ready, failure }

class PortfolioSelectionState {
  PortfolioSelectionState({
    this.status = PortfolioLoadStatus.initial,
    List<Portfolio> portfolios = const [],
    this.selectedId,
  }) : portfolios = List.unmodifiable(portfolios);

  final PortfolioLoadStatus status;
  final List<Portfolio> portfolios;
  final PortfolioId? selectedId;
}
