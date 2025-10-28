import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:t/widgets/simple_text.dart'; // Replace your_project_name with your actual project name

void main() {
  testWidgets('SimpleText displays the provided text', (
    WidgetTester tester,
  ) async {
    // Build the widget inside MaterialApp to provide context
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: SimpleText(text: 'Hello Flutter')),
      ),
    );

    // Check if the text is displayed
    expect(find.text('Hello Flutter'), findsOneWidget);
    expect(find.byKey(Key('simpleText')), findsOneWidget);
  });
}
