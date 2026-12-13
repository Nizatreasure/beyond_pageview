import 'app_route.dart';

class Journey {
  const Journey({
    required this.name,
    required this.steps,
    required this.successRoute,
  });

  final String name;
  final List<AppRoute> steps;
  final AppRoute successRoute;

  int? stepNumber(AppRoute? route) {
    if (route == null) return null;
    final index = steps.indexOf(route);
    return index < 0 ? null : index + 1;
  }
}
