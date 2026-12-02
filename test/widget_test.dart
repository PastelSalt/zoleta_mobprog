import 'package:flutter_test/flutter_test.dart';
import 'package:zoleta_mobprog/main.dart';

void main() {
  testWidgets('MainApp smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MainApp());

    // Verify that Zoleta Social title is displayed.
    expect(find.text('Zoleta Social'), findsOneWidget);
  });
}
