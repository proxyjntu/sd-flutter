import 'package:flutter/material.dart';

class SimpleText extends StatelessWidget {
  final String text;

  const SimpleText({Key? key, required this.text}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(text, key: Key('simpleText'));
  }
}
