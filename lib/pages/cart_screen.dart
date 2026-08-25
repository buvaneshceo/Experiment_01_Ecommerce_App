import 'package:flutter/material.dart';
import '../models/product.dart';
import 'checkout_screen.dart';

class CartScreen extends StatefulWidget {
  final Map<Product, int> cart;

  const CartScreen({
    super.key,
    required this.cart,
  });

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  double get total {
    return widget.cart.entries.fold(
      0,
      (sum, entry) {
        return sum + entry.key.price * entry.value;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cart'),
      ),

      body: Column(
        children: [
          Expanded(
            child: widget.cart.isEmpty
                ? const Center(
                    child: Text(
                      'Your cart is empty',
                      style: TextStyle(fontSize: 18),
                    ),
                  )
                : ListView(
                    children: widget.cart.entries.map((entry) {
                      final product = entry.key;
                      final quantity = entry.value;

                      return ListTile(
                        leading: Text(
                          product.icon,
                          style: const TextStyle(fontSize: 30),
                        ),

                        title: Text(product.name),

                        subtitle: Text(
                          '₹${product.price.toStringAsFixed(0)} × $quantity',
                        ),

                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(
                                Icons.remove_circle_outline,
                              ),
                              onPressed: () {
                                setState(() {
                                  if (quantity > 1) {
                                    widget.cart[product] =
                                        quantity - 1;
                                  } else {
                                    widget.cart.remove(product);
                                  }
                                });
                              },
                            ),

                            Text(
                              '$quantity',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            IconButton(
                              icon: const Icon(
                                Icons.add_circle_outline,
                              ),
                              onPressed: () {
                                setState(() {
                                  widget.cart[product] =
                                      quantity + 1;
                                });
                              },
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),

            child: Column(
              children: [
                Text(
                  'Total: ₹${total.toStringAsFixed(0)}',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                SizedBox(
                  width: double.infinity,

                  child: ElevatedButton(
                    onPressed: widget.cart.isEmpty
                        ? null
                        : () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => CheckoutScreen(
                                  total: total,
                                ),
                              ),
                            );
                          },

                    child: const Text(
                      'Proceed to Checkout',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}