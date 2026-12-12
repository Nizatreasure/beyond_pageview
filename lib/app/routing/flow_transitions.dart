import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

CustomTransitionPage<void> flowPage(
  BuildContext context,
  GoRouterState state, {
  required Widget child,
}) {
  final duration = MediaQuery.disableAnimationsOf(context)
      ? Duration.zero
      : const Duration(milliseconds: 300);

  return CustomTransitionPage<void>(
    key: state.pageKey,
    name: state.name,
    transitionDuration: duration,
    reverseTransitionDuration: duration,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curve = CurveTween(curve: Curves.easeInOut);
      final enter = Tween(begin: const Offset(1, 0), end: Offset.zero);
      final leave = Tween(begin: Offset.zero, end: const Offset(-1, 0));

      // The next route drives this page to the left. Back reverses both
      // slides, bringing this page back as the next one moves right.
      return SlideTransition(
        position: animation.drive(curve).drive(enter),
        child: SlideTransition(
          position: secondaryAnimation.drive(curve).drive(leave),
          child: child,
        ),
      );
    },
  );
}
