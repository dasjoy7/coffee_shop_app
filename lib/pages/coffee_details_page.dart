import 'package:flutter/material.dart';
import '../models/coffee.dart';
import '../app_state.dart';

class CoffeeDetailsPage extends StatelessWidget {
  final Coffee coffee;
  const CoffeeDetailsPage({super.key, required this.coffee});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(coffee.name)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(coffee.description),
            Text('Price: \$${coffee.price}'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                AppState.cart.add(coffee);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Added to cart')),
                );
              },
              child: const Text('Add to Cart'),
            )
          ],
        ),
      ),
    );
  }
}
