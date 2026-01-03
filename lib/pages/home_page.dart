import 'package:flutter/material.dart';
import '../models/coffee.dart';
import '../widgets/coffee_card.dart';
import '../widgets/bottom_nav.dart';
import 'coffee_details_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static final coffees = [
    Coffee(name: 'Espresso', description: 'Strong coffee', price: 2.5),
    Coffee(name: 'Latte', description: 'Milk coffee', price: 3.0),
    Coffee(name: 'Cappuccino', description: 'Foamy coffee', price: 3.5),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const BottomNav(index: 0),
      appBar: AppBar(title: const Text('Coffee Menu')),
      body: ListView.builder(
        itemCount: coffees.length,
        itemBuilder: (_, i) => CoffeeCard(
          coffee: coffees[i],
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => CoffeeDetailsPage(coffee: coffees[i]),
            ),
          ),
        ),
      ),
    );
  }
}
