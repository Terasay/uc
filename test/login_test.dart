import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:uc/login_page.dart';

void main() {
  testWidgets('Login page displays required widgets', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(MaterialApp(home: LoginPage()));

    expect(find.byKey(ValueKey('email')), findsOneWidget);

    expect(find.byKey(ValueKey('password')), findsOneWidget);

    expect(find.byKey(ValueKey('login')), findsOneWidget);
  });
}
