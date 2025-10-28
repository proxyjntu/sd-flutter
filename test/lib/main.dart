import 'package:flutter/material.dart';
import 'simple_text.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Simple Text Demo',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Simple Text Example'),
        ),
        body: const Center(
          child: SimpleText(text: 'Hello, Flutter!'),
        ),
      ),
    );
  }
}
