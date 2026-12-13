import '../../flow/models/investment_configuration.dart';
import '../../flow/models/portfolio.dart';
import '../allocation_calculator.dart';

class InvestmentAllocationState {
  InvestmentAllocationState({
    this.amount = '',
    required this.shares,
    required this.bonds,
    required this.cash,
  }) : amountPence = parseAmountPence(amount),
       sharesPercent = _percentage(shares),
       bondsPercent = _percentage(bonds),
       cashPercent = _percentage(cash);

  final String amount;
  final String shares;
  final String bonds;
  final String cash;

  final int? amountPence;
  final int? sharesPercent;
  final int? bondsPercent;
  final int? cashPercent;

  static int? _percentage(String input) {
    if (!RegExp(r'^\d+$').hasMatch(input)) return null;
    final value = int.tryParse(input);
    return value != null && value <= 100 ? value : null;
  }

  ({int shares, int bonds, int cash})? get _percentages {
    final shares = sharesPercent;
    final bonds = bondsPercent;
    final cash = cashPercent;
    if (shares == null || bonds == null || cash == null) return null;
    return (shares: shares, bonds: bonds, cash: cash);
  }

  int? get total {
    final values = _percentages;
    if (values == null) return null;
    return values.shares + values.bonds + values.cash;
  }

  InvestmentConfiguration? get configuration {
    final pence = amountPence;
    final values = _percentages;
    if (pence == null || values == null || total != 100) return null;
    return InvestmentConfiguration.tryCreate(
      pence,
      AssetMix(shares: values.shares, bonds: values.bonds, cash: values.cash),
    );
  }
}
