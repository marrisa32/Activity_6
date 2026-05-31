import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CartScreen(),
    );
  }
}

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  int _count = 0;

  // setState() updates the UI after increasing the cart count.
  void _add() {
    setState(() {
      _count++;
    });
  }

  // setState() updates the UI after decreasing the cart count.
  // The count will never go below zero.
  void _remove() {
    setState(() {
      if (_count > 0) {
        _count--;
      }
    });
  }

  // Resets the cart count to zero and refreshes the UI.
  void _clearCart() {
    setState(() {
      _count = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shopping Cart'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // Change this to Colors.green during Hot Reload
            const Icon(
              Icons.shopping_cart,
              size: 72,
              color: Colors.green,
            ),

            const SizedBox(height: 20),

            Text(
              'Items in Cart: $_count',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                ElevatedButton(
                  onPressed: _add,
                  child: const Text('Add Item'),
                ),

                const SizedBox(width: 16),

                ElevatedButton(
                  onPressed: _remove,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                  ),
                  child: const Text('Remove Item'),
                ),
              ],
            ),

            const SizedBox(height: 20),

            TextButton(
              onPressed: _clearCart,
              child: const Text('Clear Cart'),
            ),
          ],
        ),
      ),
    );
  }
}