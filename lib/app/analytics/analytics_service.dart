import 'package:flutter/foundation.dart';

enum JourneyOutcome { completed, abandoned }

// This example prints events locally. It sends no answers or amounts.
class AnalyticsService {
  void screenViewed(String screen) => debugPrint('[Screen Viewed] $screen');

  void journeyStarted(String journey) =>
      debugPrint('[Journey Started] $journey');

  void journeyEnded(String journey, JourneyOutcome outcome, String lastStep) {
    debugPrint(
      '[Journey Ended] $journey - ${outcome.name} (last step: $lastStep)',
    );
  }
}
