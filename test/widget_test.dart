// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:call_saathi_ai/main.dart';

void main() {
  testWidgets('home shows assistant preview and sample call list', (
    tester,
  ) async {
    await tester.pumpWidget(const CallSaathiApp());

    expect(find.text('Assistant preview'), findsOneWidget);
    expect(
      find.text('Preview app: calls and payments are not connected yet.'),
      findsOneWidget,
    );
    expect(find.text('Aarav Mehta'), findsOneWidget);
  });

  testWidgets('Plus page explains billing is not connected', (tester) async {
    await tester.pumpWidget(const CallSaathiApp());
    await tester.tap(find.byTooltip('Explore Plus').first);
    await tester.pumpAndSettle();

    expect(find.text('Included with Plus'), findsOneWidget);
    expect(find.text('Membership checkout not connected'), findsOneWidget);
  });

  testWidgets('calls tab filters sample activity', (tester) async {
    await tester.pumpWidget(const CallSaathiApp());
    await tester.tap(find.text('Calls'));
    await tester.pumpAndSettle();

    expect(find.text('Your conversations'), findsOneWidget);
    await tester.tap(find.text('Unknown'));
    await tester.pumpAndSettle();

    expect(find.text('Aarav Mehta'), findsNothing);
    expect(find.text('Unknown caller'), findsWidgets);
  });
}
