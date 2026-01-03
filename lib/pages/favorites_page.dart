import 'package:flutter/material.dart';
import '../app_state.dart';
import '../widgets/bottom_nav.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const BottomNav(index: 2),
      appBar: AppBar(title: const Text('Favorites')),
      body: ListView(
        children: AppState.favorites
            .map((c) => ListTile(title: Text(c.name)))
            .toList(),
      ),
    );
  }
}
