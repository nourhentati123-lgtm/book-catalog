import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('Home screen test', (WidgetTester tester) async {
    await tester.pumpWidget(const AppBook());

    expect(find.text('Découvrir les livres'), findsOneWidget);
    expect(find.text('Livre du jour'), findsOneWidget);
  });
}