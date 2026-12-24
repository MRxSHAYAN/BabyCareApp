import 'package:flutter/material.dart';
import 'package:babycare/core/data/products.dart';

// A single cart line item.
class CartItem {
  final Product product;
  int qty;

  CartItem({required this.product, this.qty = 1});

  double get lineTotal => product.price * qty.toDouble();
}

// Central shared state for cart and wishlist.
// Owned by HomeScreen and passed down to screens that need it.
class AppState extends ChangeNotifier {
  final List<CartItem> cartItems = [];

  // Pre-load 4 sample wishlist items so the wishlist tab is never empty on first launch.
  final List<Product> wishlistItems = [
    allProducts.firstWhere((p) => p.id == 'p013'), // Baby Skincare Gift Set
    allProducts.firstWhere((p) => p.id == 'p016'), // Gentle Nourishing Lotion
    allProducts.firstWhere((p) => p.id == 'p009'), // Plush Teddy Bear
    allProducts.firstWhere((p) => p.id == 'p021'), // Baby Sleeping Blanket
  ];

  // ── Cart ──────────────────────────────────────────────────────────────────

  bool isInCart(String productId) {
    return cartItems.any((item) => item.product.id == productId);
  }

  void addToCart(Product product, {int qty = 1}) {
    final existing = cartItems.where((item) => item.product.id == product.id);
    if (existing.isNotEmpty) {
      existing.first.qty += qty;
    } else {
      cartItems.add(CartItem(product: product, qty: qty));
    }
    notifyListeners();
  }

  void removeFromCart(String productId) {
    cartItems.removeWhere((item) => item.product.id == productId);
    notifyListeners();
  }

  void updateQty(String productId, int qty) {
    final item = cartItems.where((i) => i.product.id == productId);
    if (item.isNotEmpty) {
      if (qty <= 0) {
        removeFromCart(productId);
      } else {
        item.first.qty = qty;
        notifyListeners();
      }
    }
  }

  int get cartCount => cartItems.fold(0, (sum, item) => sum + item.qty);

  double get cartTotal => cartItems.fold(0.0, (sum, item) => sum + item.lineTotal);

  // ── Wishlist ──────────────────────────────────────────────────────────────

  bool isInWishlist(String productId) {
    return wishlistItems.any((p) => p.id == productId);
  }

  void toggleWishlist(Product product) {
    if (isInWishlist(product.id)) {
      wishlistItems.removeWhere((p) => p.id == product.id);
    } else {
      wishlistItems.add(product);
    }
    notifyListeners();
  }
}
