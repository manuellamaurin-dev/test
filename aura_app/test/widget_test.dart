import 'package:flutter_test/flutter_test.dart';
import 'package:aura_app/main.dart';

void main() {
  testWidgets('AuraApp renders MainShell', (WidgetTester tester) async {
    await tester.pumpWidget(const AuraApp());
    // Verify the app loads with the Guide screen title
    expect(find.text('The Guide'), findsOneWidget);
  });
}
