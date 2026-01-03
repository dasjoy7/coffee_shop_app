import 'package:flutter/material.dart';
import '../app_state.dart';
import '../widgets/bottom_nav.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const BottomNav(index: 1),
      appBar: AppBar(title: const Text('Cart')),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: AppState.cart
                  .map((c) => ListTile(title: Text(c.name)))
                  .toList(),
            ),
          ),
          Text('Total: \$${AppState.totalPrice}'),
        ],
      ),
    );
  }
}
