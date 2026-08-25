import 'package:flutter/material.dart';
import 'pages/catalog_screen.dart';

void main() {
  runApp(const ShopApp());
}

class ShopApp extends StatelessWidget {
  const ShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'E-Commerce App',

      theme: ThemeData(
        primarySwatch: Colors.indigo,
      ),

      home: const CatalogScreen(),
    );
  }
}