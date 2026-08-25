
import 'package:flutter/material.dart';

class Product {
  final String name;
  final String icon;
  final double price;

  Product(this.name, this.icon, this.price);
}

// Sample product catalog
final List<Product> catalog = [
  Product('Wrist Watch', '⌚', 2199),
  Product('Backpack', '🎒', 999),
  Product('Headphones', '🎧', 1799),
  Product('Running Shoes', '👟', 1499),
];