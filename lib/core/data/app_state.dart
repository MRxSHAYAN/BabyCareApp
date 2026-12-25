import 'package:flutter/material.dart';
import 'package:babycare/core/data/products.dart';

class CartItem {
  final Product product;
  int qty;
  CartItem({required this.product, this.qty = 1});
  double get lineTotal => product.price * qty.toDouble();
}

class AppState extends ChangeNotifier {
  // Cart starts empty every session.
  final List<CartItem> cartItems = [];

  // Wishlist pre-loaded with 4 sample items.
  final List<Product> wishlistItems = [
    allProducts.firstWhere((p) => p.id == 'p013'),
    allProducts.firstWhere((p) => p.id == 'p016'),
    allProducts.firstWhere((p) => p.id == 'p009'),
    allProducts.firstWhere((p) => p.id == 'p021'),
  ];

  // ── Cart ──────────────────────────────────────────────────────────────────

  bool isInCart(String productId) =>
      cartItems.any((i) => i.product.id == productId);

  void addToCart(Product product, {int qty = 1}) {
    final match = cartItems.where((i) => i.product.id == product.id);
    if (match.isNotEmpty) {
      match.first.qty += qty;
    } else {
      cartItems.add(CartItem(product: product, qty: qty));
    }
    notifyListeners();
  }

  void removeFromCart(String productId) {
    cartItems.removeWhere((i) => i.product.id == productId);
    notifyListeners();
  }

  void updateQty(String productId, int qty) {
    if (qty <= 0) {
      removeFromCart(productId);
      return;
    }
    final match = cartItems.where((i) => i.product.id == productId);
    if (match.isNotEmpty) {
      match.first.qty = qty;
      notifyListeners();
    }
  }

  void clearCart() {
    cartItems.clear();
    notifyListeners();
  }

  int get cartCount => cartItems.fold(0, (s, i) => s + i.qty);
  double get cartTotal => cartItems.fold(0.0, (s, i) => s + i.lineTotal);

  // ── Wishlist ──────────────────────────────────────────────────────────────

  bool isInWishlist(String productId) =>
      wishlistItems.any((p) => p.id == productId);

  void toggleWishlist(Product product) {
    if (isInWishlist(product.id)) {
      wishlistItems.removeWhere((p) => p.id == product.id);
    } else {
      wishlistItems.add(product);
    }
    notifyListeners();
  }
}
