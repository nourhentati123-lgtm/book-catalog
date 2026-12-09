import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('Book Catalog test', (WidgetTester tester) async {
    await tester.pumpWidget(const AppBook());

    expect(find.text('Book Catalog'), findsOneWidget);
    expect(find.text('Le Petit Prince'), findsOneWidget);
    expect(find.text('L\'Étranger'), findsOneWidget);
    expect(find.text('Les Misérables'), findsOneWidget);
  });
}