import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peak_form/core/main.dart';

void main() {
  testWidgets('App launches and shows the welcome screen', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: PeakFormApp()));
    await tester.pumpAndSettle();

    expect(find.text('Peak Form'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
  });
}
