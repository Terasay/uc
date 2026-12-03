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
  });
}
