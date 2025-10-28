import 'package:flutter/material.dart';

class SimpleText extends StatelessWidget {
  final String text;

  const SimpleText({required this.text, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(text);
  }
}
