import 'package:flutter/material.dart';
import '../models/coffee.dart';
import '../app_state.dart';

class CoffeeCard extends StatelessWidget {
  final Coffee coffee;
  final VoidCallback onTap;

  const CoffeeCard({super.key, required this.coffee, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(coffee.name),
        subtitle: Text('\$${coffee.price}'),
        trailing: IconButton(
          icon: const Icon(Icons.favorite_border),
          onPressed: () {
            AppState.favorites.add(coffee);
          },
        ),
        onTap: onTap,
      ),
    );
  }
}
