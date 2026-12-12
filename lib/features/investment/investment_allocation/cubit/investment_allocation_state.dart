import '../../flow/models/portfolio.dart';
import '../../flow/models/investment_configuration.dart';

import '../allocation_calculator.dart';

class InvestmentAllocationState {
  const InvestmentAllocationState({
    this.amount = '',
    required this.shares,
    required this.bonds,
    required this.cash,
  });

  final String amount;
  final String shares;
  final String bonds;
  final String cash;

  int? get amountPence => parseAmountPence(amount);

  static int? percentage(String input) {
    if (!RegExp(r'^\d+$').hasMatch(input)) return null;
    final value = int.tryParse(input);
    return value != null && value <= 100 ? value : null;
  }

  int? get total {
    final s = percentage(shares);
    final b = percentage(bonds);
    final c = percentage(cash);
    if (s == null || b == null || c == null) return null;
    return s + b + c;
  }

  InvestmentConfiguration? get configuration {
    final pence = amountPence;
    if (pence == null || total != 100) return null;
    return InvestmentConfiguration.tryCreate(
      pence,
      AssetMix(
        shares: int.parse(shares),
        bonds: int.parse(bonds),
        cash: int.parse(cash),
      ),
    );
  }
}
