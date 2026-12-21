// lib/backend/firebase/firestore/product_service.dart
//
// Firestore products service — stub only.
// No Firebase packages are installed yet.
//
// Firestore collection : products
// Document ID          : product ID (e.g. "p001")
//
// Schema
// ──────
// Field           Type      Required   Notes
// id              String    yes        same as document ID
// name            String    yes
// brand           String    yes
// category        String    yes        matches Category.* constants in products.dart
// size            String    yes        e.g. "200 ml", "0–3 months"
// description     String    yes
// price           Number    yes        PKR, stored as integer
// originalPrice   Number    no         non-null means active discount
// rating          Number    yes        0.0–5.0
// reviewCount     Number    yes
// imageUrl        String    yes        Pexels CDN URL or Firebase Storage URL
// isAvailable     Boolean   yes
// createdAt       Timestamp yes
//
// Note: cardBg (the tint color behind the product image) is NOT stored in
// Firestore. The UI derives it from the product category using a local map.

import 'package:babycare/core/data/products.dart';

class ProductService {
  // Fetch all products from Firestore.
  // Firebase:
  //   final snap = await FirebaseFirestore.instance.collection('products').get();
  //   return snap.docs.map((d) => Product.fromMap(d.data())).toList();
  Future<List<Product>> getAllProducts() async {
    throw UnimplementedError('Connect Firestore first.');
  }

  // Fetch products filtered by category.
  // Firebase:
  //   final snap = await FirebaseFirestore.instance
  //       .collection('products')
  //       .where('category', isEqualTo: category)
  //       .get();
  Future<List<Product>> getByCategory(String category) async {
    throw UnimplementedError('Connect Firestore first.');
  }

  // Fetch a single product by its ID.
  // Firebase:
  //   final doc = await FirebaseFirestore.instance
  //       .collection('products').doc(id).get();
  Future<Product?> getProduct(String id) async {
    throw UnimplementedError('Connect Firestore first.');
  }
}
