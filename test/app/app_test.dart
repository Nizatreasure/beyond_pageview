import 'package:beyond_pageview/app/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('opens Home with the simulation disclaimer', (tester) async {
    await tester.pumpWidget(const BeyondPageViewApp());
    await tester.pumpAndSettle();

    expect(find.text('Portfolio builder'), findsOneWidget);
    expect(find.textContaining('No money will be invested.'), findsOneWidget);
    expect(find.text('Start investment journey'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
