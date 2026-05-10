import 'package:flutter_test/flutter_test.dart';

import 'package:assignment4/app.dart';

void main() {
  testWidgets('Dashboard loads', (WidgetTester tester) async {
    await tester.pumpWidget(const App());

    expect(find.text('Dashboard'), findsOneWidget);
    expect(find.text('Employee'), findsOneWidget);
    expect(find.text('Grid View'), findsOneWidget);
  });
}