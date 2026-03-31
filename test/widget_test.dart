import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:app/main.dart';
import 'package:app/mock/mock_data.dart';

void main() {
  testWidgets('Yoga Room AI app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const YogaRoomAIApp());

    // Verify that the Home screen is displayed.
    expect(find.text('Yoga Sanctuary'), findsOneWidget);
    expect(find.text('Design your peaceful space.'), findsOneWidget);

    // Verify navigation tabs exist.
    expect(find.byIcon(CupertinoIcons.house_fill), findsOneWidget);
    expect(find.byIcon(CupertinoIcons.plus_circle_fill), findsOneWidget);
    expect(find.byIcon(CupertinoIcons.time_solid), findsOneWidget);
    expect(find.byIcon(CupertinoIcons.settings_solid), findsOneWidget);
  });
}
