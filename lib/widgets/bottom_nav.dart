import 'package:flutter/material.dart';
import '../pages/home_page.dart';
import '../pages/cart_page.dart';
import '../pages/favorites_page.dart';
import '../pages/profile_page.dart';

class BottomNav extends StatelessWidget {
  final int index;
  const BottomNav({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: index,
      onTap: (i) {
        Widget page;
        if (i == 0) page = const HomePage();
        else if (i == 1) page = const CartPage();
        else if (i == 2) page = const FavoritesPage();
        else page = const ProfilePage();

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => page),
        );
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.coffee), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
        BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favorites'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
      ],
    );
  }
}
