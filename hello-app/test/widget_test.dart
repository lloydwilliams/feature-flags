import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:hello_app/main.dart';

void main() {
  testWidgets('shows the heading, logo, name field and button', (tester) async {
    await tester.pumpWidget(const HelloApp());

    expect(find.text('Hello'), findsOneWidget);
    expect(find.byKey(const Key('logo')), findsOneWidget);
    expect(find.byKey(const Key('nameField')), findsOneWidget);
    expect(find.text('Say Hello'), findsOneWidget);
    expect(find.byKey(const Key('greeting')), findsNothing);
  });

  testWidgets('tapping Say Hello greets the entered name', (tester) async {
    await tester.pumpWidget(const HelloApp());

    await tester.enterText(find.byKey(const Key('nameField')), 'Lloyd');
    await tester.tap(find.text('Say Hello'));
    await tester.pump();

    expect(find.text('Hello Lloyd!'), findsOneWidget);
  });

  testWidgets('tapping Say Hello with no name asks for a name', (tester) async {
    await tester.pumpWidget(const HelloApp());

    await tester.enterText(find.byKey(const Key('nameField')), '   ');
    await tester.tap(find.text('Say Hello'));
    await tester.pump();

    expect(find.text('Please enter your name.'), findsOneWidget);
    expect(find.byKey(const Key('greeting')), findsNothing);
  });
}
