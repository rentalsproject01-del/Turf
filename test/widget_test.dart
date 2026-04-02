import 'package:flutter_test/flutter_test.dart';

import 'package:turf/app/app.dart';

void main() {
  testWidgets('renders splash page on startup', (WidgetTester tester) async {
    await tester.pumpWidget(const App());
    await tester.pumpAndSettle();

    expect(find.text('Turf Booking App'), findsOneWidget);
    expect(find.text('Splash'), findsOneWidget);
  });
}
