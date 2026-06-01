import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hidden_seekers/app.dart';

void main() {
  testWidgets('Home screen renders', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: HiddenSeekersApp()),
    );
    await tester.pumpAndSettle();
    expect(find.text('Hidden Seekers'), findsOneWidget);
  });
}
