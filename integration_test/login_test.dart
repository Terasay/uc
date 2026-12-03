import 'package:integration_test/integration_test.dart';
import 'package:uc/main.dart' as app;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Login integration test', (WidgetTester tester) async {
    app.main();
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byKey(ValueKey('email')));

    expect(find.byKey(ValueKey('email')), findsOneWidget);

    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byKey(ValueKey('password')));

    expect(find.byKey(ValueKey('password')), findsOneWidget);

    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byKey(ValueKey('login')));

    expect(find.byKey(ValueKey('login')), findsOneWidget);

    await tester.tap(find.byKey(ValueKey('login')));

    await tester.pumpAndSettle();

    expect(find.text('Fields cannot be empty'), findsOneWidget);

    await tester.pump(Duration(seconds: 4));

    await tester.pumpAndSettle();

    expect(find.text('Fields cannot be empty'), findsNothing);

    await tester.ensureVisible(find.byKey(ValueKey('email')));

    await tester.enterText(find.byKey(ValueKey('email')), 'admin@taskflow.com');

    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byKey(ValueKey('password')));

    await tester.enterText(find.byKey(ValueKey('password')), '123456');

    await tester.ensureVisible(find.byKey(ValueKey('toggle_password')));

    var obscure = tester.widget<TextField>(
      find.byKey(ValueKey('toggle_password')),
    );

    expect(obscure.obscureText, isTrue);

    await tester.tap(find.byKey(ValueKey('toggle_password')));

    await tester.pumpAndSettle();

    obscure = tester.widget<TextField>(find.byKey(ValueKey('toggle_password')));

    expect(obscure.obscureText, isFalse);

    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byKey(ValueKey('login')));

    await tester.tap(find.byKey(ValueKey('login')));

    await tester.pumpAndSettle();

    expect(find.byKey(ValueKey('home_page')), findsOneWidget);
  });
}
