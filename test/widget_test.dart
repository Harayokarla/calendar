import 'package:flutter_test/flutter_test.dart';

import 'package:number_calendar/main.dart';

void main() {
  testWidgets('shows calendar and selected date', (WidgetTester tester) async {
    await tester.pumpWidget(const CalendarApp());

    final today = DateTime.now();
    expect(find.text('My Calendar'), findsOneWidget);
    expect(
      find.text('Selected: ${today.day}/${today.month}/${today.year}'),
      findsOneWidget,
    );
  });
}
