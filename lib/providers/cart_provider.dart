import 'package:flutter/material.dart';
import '../models/food_item.dart';
import '../models/cart_item.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];
  int _ordersCount = 0;
  final List<Map<String, dynamic>> _orders = [];

  List<CartItem> get items => _items;
  int get ordersCount => _ordersCount;
  List<Map<String, dynamic>> get orders => _orders;

  int get itemCount {
    return _items.fold(0, (sum, item) => sum + item.quantity);
  }

  int get uniqueItemCount {
    return _items.length;
  }

  double get totalPrice {
    return _items.fold(0, (sum, item) => sum + item.totalPrice);
  }

  void addToCart(FoodItem food) {
    final existingIndex = _items.indexWhere((item) => item.food.id == food.id);

    if (existingIndex >= 0) {
      _items[existingIndex].quantity++;
    } else {
      _items.add(CartItem(food: food));
    }
    notifyListeners();
  }

  void removeFromCart(String foodId) {
    _items.removeWhere((item) => item.food.id == foodId);
    notifyListeners();
  }

  void updateQuantity(String foodId, int quantity) {
    final index = _items.indexWhere((item) => item.food.id == foodId);
    if (index >= 0) {
      if (quantity <= 0) {
        _items.removeAt(index);
      } else {
        _items[index].quantity = quantity;
      }
      notifyListeners();
    }
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  void placeOrder({
    required String city,
    required String address,
    required String phone,
  }) {
    if (_items.isNotEmpty) {
      _ordersCount++;

      final order = {
        'id': _ordersCount,
        'date': DateTime.now(),
        'items': _items
            .map(
              (item) => {
                'name': item.food.name,
                'quantity': item.quantity,
                'price': item.food.price,
                'total': item.totalPrice,
                'imagePath': item.food.imagePath,
              },
            )
            .toList(),
        'total': totalPrice,
        'city': city,
        'address': address,
        'phone': phone,
      };

      _orders.insert(0, order);
      _items.clear();
      notifyListeners();
    }
  }
}
