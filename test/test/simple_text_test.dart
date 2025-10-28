import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:your_flutter_project/simple_text.dart';  // Replace 'your_flutter_project' with your actual project name from pubspec.yaml

void main() {
  testWidgets('SimpleText displays the correct text', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SimpleText(text: 'Hello, Flutter!'),
        ),
      ),
    );

    expect(find.text('Hello, Flutter!'), findsOneWidget);
  });
}
