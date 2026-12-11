import 'package:flutter_test/flutter_test.dart';

import 'package:number_calendar/main.dart';

void main() {
  testWidgets('shows year calendar and navigates between years', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CalendarApp());

    expect(find.text('Year Calendar'), findsOneWidget);
    expect(find.text('January'), findsOneWidget);
    expect(find.text('December'), findsOneWidget);

    await tester.tap(find.byTooltip('Next year'));
    await tester.pump();

    expect(find.text('${DateTime.now().year + 1}'), findsOneWidget);
  });
}
