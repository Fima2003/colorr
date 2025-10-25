import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:colorr/main.dart';

void main() {
  const centerThreshold = 3.0;
  testWidgets(
    'Shows "Hey There" centered and toggles background color on tap',
    (WidgetTester tester) async {
      await tester.pumpWidget(const Main());

      expect(
        find.text('Hey there'),
        findsOneWidget,
        reason: 'Expected to find the text "Hey There" in the widget tree',
      );

      final scaffoldFinder = find.byType(Scaffold);
      expect(
        scaffoldFinder,
        findsOneWidget,
        reason: 'Expected one Scaffold in the widget tree',
      );

      final textCenter = tester.getCenter(find.text('Hey there'));
      final scaffoldCenter = tester.getCenter(scaffoldFinder);

      final distance = (textCenter - scaffoldCenter).distance;
      expect(
        distance < centerThreshold,
        isTrue,
        reason:
            'Expected the "Hey there" text to be centered (distance $distance)',
      );

      Color? readBackgroundColor() {
        final Scaffold scaffold = tester.widget<Scaffold>(scaffoldFinder);

        return scaffold.backgroundColor;
      }

      final before = readBackgroundColor() ?? Colors.transparent;

      await tester.tapAt(const Offset(10, 10));
      await tester.pumpAndSettle();

      final after = readBackgroundColor() ?? Colors.transparent;

      expect(
        before != after,
        isTrue,
        reason:
            '''
          Expected background color to change after tapping (before: $before,
          after: $after)
          ''',
      );
    },
  );
}
