import 'package:flutter_bloc/flutter_bloc.dart';

import '../../flow/models/portfolio.dart';
import 'investment_allocation_state.dart';

class InvestmentAllocationCubit extends Cubit<InvestmentAllocationState> {
  InvestmentAllocationCubit(AssetMix mix, {InvestmentAllocationState? draft})
    : super(
        draft ??
            InvestmentAllocationState(
              shares: mix.shares.toString(),
              bonds: mix.bonds.toString(),
              cash: mix.cash.toString(),
            ),
      );

  void update({String? amount, String? shares, String? bonds, String? cash}) {
    emit(
      InvestmentAllocationState(
        amount: amount ?? state.amount,
        shares: shares ?? state.shares,
        bonds: bonds ?? state.bonds,
        cash: cash ?? state.cash,
      ),
    );
  }
}
