// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:mood_tracker/main.dart';

void main() {
  testWidgets('Mood tracker renders key labels', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});

    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Mood Tracker'), findsOneWidget);
    expect(find.text('Happy'), findsOneWidget);
    expect(find.text('Neutral'), findsOneWidget);
    expect(find.text('Sad'), findsOneWidget);
  });
}
