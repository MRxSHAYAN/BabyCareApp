import 'package:flutter/material.dart';
import 'package:babycare/core/data/products.dart';

// One line in the cart.
class CartItem {
  final Product product;
  int qty;

  CartItem({required this.product, this.qty = 1});

  int get lineTotal => product.price * qty;
  String get formattedLineTotal => product.formattedPrice; // uses Product helper
}

// Shared cart state.  Created once in HomeScreen and passed by constructor.
class CartNotifier extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  int get totalQty => _items.fold(0, (s, i) => s + i.qty);
  int get subtotal  => _items.fold(0, (s, i) => s + i.lineTotal);

  bool contains(String productId) =>
      _items.any((i) => i.product.id == productId);

  void add(Product product) {
    final existing = _items.where((i) => i.product.id == product.id);
    if (existing.isNotEmpty) {
      existing.first.qty++;
    } else {
      _items.add(CartItem(product: product));
    }
    notifyListeners();
  }

  void remove(String productId) {
    _items.removeWhere((i) => i.product.id == productId);
    notifyListeners();
  }

  void increaseQty(String productId) {
    final item = _items.firstWhere((i) => i.product.id == productId);
    item.qty++;
    notifyListeners();
  }

  void decreaseQty(String productId) {
    final item = _items.firstWhere((i) => i.product.id == productId);
    if (item.qty > 1) {
      item.qty--;
    } else {
      _items.removeWhere((i) => i.product.id == productId);
    }
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
