import 'package:flutter/widgets.dart';

import '../routing/app_route.dart';
import '../routing/journey.dart';
import 'analytics_service.dart';

class AnalyticsObserver extends NavigatorObserver {
  AnalyticsObserver({required this.analytics, required this.journeys});

  final AnalyticsService analytics;
  final List<Journey> journeys;

  // The root and shell have separate stacks, so previousTopRoute alone
  // cannot tell us which step was visible before the shell closed.
  AppRoute? _lastScreen;

  Journey? _activeJourney;

  @override
  void didChangeTop(Route<dynamic> topRoute, Route<dynamic>? previousTopRoute) {
    final screen = AppRoute.fromName(topRoute.settings.name);
    if (screen == null || screen == _lastScreen) return;

    final journey = _activeJourney;
    if (journey != null && !journey.steps.contains(screen)) {
      _endJourney(journey, screen);
    }

    if (_activeJourney == null) {
      _startJourneyIfNeeded(screen);
    }

    // Success keeps the journey name even though the journey has ended.
    final owner = screen == journey?.successRoute ? journey : _activeJourney;
    _trackScreen(screen, owner);
    _lastScreen = screen;
  }

  void _startJourneyIfNeeded(AppRoute screen) {
    for (final journey in journeys) {
      if (journey.steps.firstOrNull != screen) continue;

      _activeJourney = journey;
      analytics.journeyStarted(journey.name);
      return;
    }
  }

  void _endJourney(Journey journey, AppRoute destination) {
    final outcome = destination == journey.successRoute
        ? JourneyOutcome.completed
        : JourneyOutcome.abandoned;
    final lastStep = _lastScreen ?? journey.steps.first;
    analytics.journeyEnded(
      journey.name,
      outcome,
      lastStep.analyticsName ?? lastStep.name,
    );
    _activeJourney = null;
  }

  void _trackScreen(AppRoute screen, Journey? journey) {
    final label = screen.analyticsName;
    if (label == null) return;

    analytics.screenViewed(
      journey == null ? label : '${journey.name} - $label',
    );
  }
}
