class FakeSubmissionRepository {
  FakeSubmissionRepository({
    this.delay = const Duration(milliseconds: 650),
    this.failFirst = const bool.fromEnvironment('FAIL_FIRST_SUBMISSION'),
  });

  final Duration delay;
  final bool failFirst;
  int _attempts = 0;

  // Simulate the wait and response without sending data or moving money.
  // Use --dart-define=FAIL_FIRST_SUBMISSION=true to try Retry once per journey.
  Future<bool> submit() async {
    final attempt = ++_attempts;
    await Future<void>.delayed(delay);
    return !failFirst || attempt > 1;
  }
}
