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

  testWidgets('Login with empty fields', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(home: LoginPage()));

    await tester.ensureVisible(find.byKey(ValueKey('login')));

    await tester.tap(find.byKey(ValueKey('login')));

    await tester.pumpAndSettle();

    expect(find.text('Fields cannot be empty'), findsOneWidget);

    expect(find.byKey(ValueKey('home_page')), findsNothing);
  });

  testWidgets('Login with short password', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(home: LoginPage()));

    await tester.ensureVisible(find.byKey(ValueKey('email')));

    await tester.enterText(find.byKey(ValueKey('email')), 'admin@taskflow.com');

    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byKey(ValueKey('password')));

    await tester.enterText(find.byKey(ValueKey('password')), '123');

    await tester.pumpAndSettle();

    await tester.tap(find.byKey(ValueKey('login')));

    await tester.pumpAndSettle();

    expect(find.text('Password must contain at least 6'), findsOneWidget);
  });

  testWidgets('Login with incorrect email', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(home: LoginPage()));

    await tester.ensureVisible(find.byKey(ValueKey('email')));

    await tester.enterText(find.byKey(ValueKey('email')), 'admin');

    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byKey(ValueKey('password')));

    await tester.enterText(find.byKey(ValueKey('password')), '123456');

    await tester.pumpAndSettle();

    await tester.tap(find.byKey(ValueKey('login')));

    await tester.pumpAndSettle();

    expect(find.text('Invalid email address'), findsOneWidget);
  });

  testWidgets('incorrect email or password', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(home: LoginPage()));

    await tester.ensureVisible(find.byKey(ValueKey('email')));

    await tester.enterText(find.byKey(ValueKey('email')), 'admin@taskflow.com');

    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byKey(ValueKey('password')));

    await tester.enterText(find.byKey(ValueKey('password')), '1234567');

    await tester.pumpAndSettle();

    await tester.tap(find.byKey(ValueKey('login')));

    await tester.pumpAndSettle();

    expect(find.text('Incorrect email or password'), findsOneWidget);
  });

  testWidgets('success login', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(home: LoginPage()));

    await tester.ensureVisible(find.byKey(ValueKey('email')));

    await tester.enterText(find.byKey(ValueKey('email')), 'admin@taskflow.com');

    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byKey(ValueKey('password')));

    await tester.enterText(find.byKey(ValueKey('password')), '123456');

    await tester.pumpAndSettle();

    await tester.tap(find.byKey(ValueKey('login')));

    await tester.pumpAndSettle();

    expect(find.byKey(ValueKey('home_page')), findsOneWidget);
  });

  testWidgets('obscure_test test', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(home: LoginPage()));

    await tester.ensureVisible(find.byKey(ValueKey('toggle_password')));

    expect(find.byIcon(Icons.visibility_off), findsOneWidget);

    var field = tester.widget<TextField>(find.byKey(ValueKey('password')));

    expect(field.obscureText, isTrue);

    await tester.tap(find.byKey(ValueKey('toggle_password')));

    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.visibility), findsOneWidget);

    field = tester.widget<TextField>(find.byKey(ValueKey('password')));

    expect(field.obscureText, isFalse);
  });
}
