import '../flow/models/portfolio.dart';

// This example accepts investments from £100 to £10,000 inclusive.
const minAmountPence = 10000;
const maxAmountPence = 1000000;

int? parseAmountPence(String input) {
  final match = RegExp(r'^(\d+)(?:\.(\d{1,2}))?$').firstMatch(input.trim());
  if (match == null) return null;

  // Read pounds and pennies separately to avoid floating-point rounding.
  final pounds = int.tryParse(match[1]!);
  if (pounds == null || pounds > maxAmountPence ~/ 100) return null;
  final pennies = int.parse((match[2] ?? '').padRight(2, '0'));
  final amount = pounds * 100 + pennies;
  return _validAmount(amount) ? amount : null;
}

bool _validAmount(int pence) =>
    pence >= minAmountPence && pence <= maxAmountPence;

typedef AllocationPence = ({int shares, int bonds, int cash});

AllocationPence? calculateAllocation(int amountPence, AssetMix mix) {
  final percentages = [mix.shares, mix.bonds, mix.cash];
  if (!_validAmount(amountPence) ||
      percentages.any((value) => value < 0 || value > 100) ||
      mix.shares + mix.bonds + mix.cash != 100) {
    return null;
  }

  final products = [for (final percent in percentages) amountPence * percent];
  final amounts = [for (final product in products) product ~/ 100];
  final leftover = amountPence - amounts.reduce((a, b) => a + b);

  // Give spare pennies to the largest fractions first. Ties go to shares,
  // then bonds, then cash, so the same input always gives the same split.
  final order = [0, 1, 2]
    ..sort((a, b) {
      final comparison = (products[b] % 100).compareTo(products[a] % 100);
      return comparison == 0 ? a.compareTo(b) : comparison;
    });
  for (var i = 0; i < leftover; i++) {
    amounts[order[i]]++;
  }
  return (shares: amounts[0], bonds: amounts[1], cash: amounts[2]);
}
