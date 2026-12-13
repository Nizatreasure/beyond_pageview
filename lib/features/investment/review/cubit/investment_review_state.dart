enum SubmissionStatus { idle, pending, failed, succeeded }

class InvestmentReviewState {
  const InvestmentReviewState({
    this.confirmed = false,
    this.status = SubmissionStatus.idle,
  });

  final bool confirmed;
  final SubmissionStatus status;

  bool get canEdit =>
      status == SubmissionStatus.idle || status == SubmissionStatus.failed;
  bool get canSubmit => confirmed && canEdit;
}
