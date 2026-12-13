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

  int stepNumber(AppRoute route) {
    final index = steps.indexOf(route);
    if (index == -1) {
      throw ArgumentError('${route.name} is not a step in $name');
    }
    return index + 1;
  }
}
