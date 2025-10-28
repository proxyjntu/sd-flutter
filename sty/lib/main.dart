// lib/main.dart
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Product Catalog',
      // Define app-wide theme here
      theme: ThemeData(
        primarySwatch: Colors.blue,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blueAccent,
          foregroundColor: Colors.white,
          titleTextStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        textTheme: const TextTheme(
          headlineMedium: TextStyle(
            fontSize: 24.0,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
          bodyLarge: TextStyle(fontSize: 16.0, color: Colors.black54),
        ),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Product Catalog')),
      body: ListView(
        children: <Widget>[
          // ProductCard using themed and custom styles
          ProductCard(
            productName: 'Gaming Mouse',
            productPrice: 59.99,
            imageUrl:
                'https://images.unsplash.com/photo-1596765798032-9c4c1a2f074d?ixlib=rb-4.0.3&q=85&fm=jpg&crop=entropy',
          ),
          ProductCard(
            productName: 'Mechanical Keyboard',
            productPrice: 129.50,
            imageUrl:
                'https://images.unsplash.com/photo-1587829749504-2041217e4f0d?ixlib=rb-4.0.3&q=85&fm=jpg&crop=entropy',
          ),
        ],
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final String productName;
  final double productPrice;
  final String imageUrl;

  const ProductCard({
    Key? key,
    required this.productName,
    required this.productPrice,
    required this.imageUrl,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Access the theme
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Card(
      elevation: 5.0,
      margin: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            ClipRRect(
              borderRadius: BorderRadius.circular(10.0),
              child: Image.network(imageUrl, fit: BoxFit.cover, height: 180.0),
            ),
            const SizedBox(height: 10.0),
            // Use themed style
            Text(productName, style: textTheme.headlineMedium),
            const SizedBox(height: 5.0),
            // Use custom style
            Text(
              '\$$productPrice',
              style: const TextStyle(
                fontSize: 18.0,
                fontWeight: FontWeight.bold,
                color: Colors.green, // Custom color
              ),
            ),
          ],
        ),
      ),
    );
  }
}
