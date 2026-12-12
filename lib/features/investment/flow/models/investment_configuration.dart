import '../../investment_allocation/allocation_calculator.dart';
import 'portfolio.dart';

class InvestmentConfiguration {
  InvestmentConfiguration._(this.amountPence, this.mix, this.breakdown);

  final int amountPence;
  final AssetMix mix;
  final AllocationPence breakdown;

  static InvestmentConfiguration? tryCreate(int amountPence, AssetMix mix) {
    final breakdown = calculateAllocation(amountPence, mix);
    if (breakdown == null) return null;
    return InvestmentConfiguration._(amountPence, mix, breakdown);
  }
}
