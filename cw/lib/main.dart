// lib/main.dart
import 'package:flutter/material.dart';
import 'package:cw/ProductCard.dart'; // Import your custom widget

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Product App'),
          backgroundColor: Colors.blueAccent,
        ),
        body: ListView(
          children: const <Widget>[
            // Use your custom ProductCard widget here
            ProductCard(
              productName: 'Wireless Headphones',
              productPrice: 199.99,
              imageUrl:
                  'https://images.unsplash.com/photo-1546435770-ed60980c65de',
            ),
            ProductCard(
              productName: 'Smartwatch',
              productPrice: 249.50,
              imageUrl:
                  'https://images.unsplash.com/photo-1579586337278-f7288591f483',
            ),
            ProductCard(
              productName: 'Laptop Stand',
              productPrice: 45.00,
              imageUrl:
                  'https://images.unsplash.com/photo-1549419149-106517a22a36',
            ),
          ],
        ),
      ),
    );
  }
}
