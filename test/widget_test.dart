import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:parifiq/app.dart';

void main() {
  testWidgets('App launches smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: ParifiqApp()));
    await tester.pump();
    expect(find.byType(ProviderScope), findsOneWidget);
  });
}
