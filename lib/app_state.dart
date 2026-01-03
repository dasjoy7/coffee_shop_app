import 'models/coffee.dart';

class AppState {
  static List<Coffee> cart = [];
  static List<Coffee> favorites = [];

  static double get totalPrice {
    double total = 0;
    for (var c in cart) {
      total += c.price;
    }
    return total;
  }
}
