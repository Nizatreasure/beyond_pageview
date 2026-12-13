import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/fake_submission_repository.dart';
import 'investment_review_state.dart';

class InvestmentReviewCubit extends Cubit<InvestmentReviewState> {
  InvestmentReviewCubit(this.repository) : super(const InvestmentReviewState());

  final FakeSubmissionRepository repository;

  void confirm(bool value) {
    if (state.canEdit) emit(InvestmentReviewState(confirmed: value));
  }

  Future<void> submit() async {
    if (isClosed || !state.canSubmit) return;
    emit(
      const InvestmentReviewState(
        confirmed: true,
        status: SubmissionStatus.pending,
      ),
    );
    final success = await repository.submit();
    if (isClosed) return;
    emit(
      InvestmentReviewState(
        confirmed: true,
        status: success ? SubmissionStatus.succeeded : SubmissionStatus.failed,
      ),
    );
  }
}
