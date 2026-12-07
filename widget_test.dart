import 'package:first_app/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('menu lists the exercises and opens one',
      (WidgetTester tester) async {
    await tester.pumpWidget(const FlutterBasicsApp());
    expect(find.text('Hello World'), findsOneWidget);

    await tester.tap(find.text('Hello World'));
    await tester.pumpAndSettle();

    expect(find.text('Hello World!'), findsOneWidget);
  });
}
