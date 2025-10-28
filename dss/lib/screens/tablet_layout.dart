import 'package:flutter/material.dart';

class TabletLayout extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final iconSize = screenWidth * 0.2;
    final fontSize = screenWidth * 0.04;

    return Padding(
      padding: EdgeInsets.all(24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Icon(Icons.tablet, size: iconSize, color: Colors.orange),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Tablet Layout',
                style: TextStyle(
                  fontSize: fontSize,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Wider layout for medium screens.',
                style: TextStyle(fontSize: fontSize * 0.8),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
