import 'package:flutter_bloc/flutter_bloc.dart';

import 'investment_review_state.dart';

class InvestmentReviewCubit extends Cubit<InvestmentReviewState> {
  InvestmentReviewCubit() : super(const InvestmentReviewState());

  void confirm(bool value) => emit(InvestmentReviewState(confirmed: value));
}
