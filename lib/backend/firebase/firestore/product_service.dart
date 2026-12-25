// Firestore products collection.
// Uncomment Firebase lines after `flutterfire configure`.
//
// Collection: products/{productId}
//   id, name, brand, category, size, description,
//   price, originalPrice, rating, reviewCount, imageUrl, isAvailable
//   (cardBg is not stored — derived from category in the UI)

// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
// import 'package:babycare/app/theme/app_colors.dart';
import 'package:babycare/core/data/products.dart';

class ProductService {
  // final _col = FirebaseFirestore.instance.collection('products');

  Future<List<Product>> getAllProducts() async {
    // try {
    //   final snap = await _col.get();
    //   return snap.docs.map((d) => _fromMap(d.data())).toList();
    // } catch (_) { return allProducts; }
    return allProducts;
  }

  Future<List<Product>> getByCategory(String category) async {
    // try {
    //   final snap = await _col
    //       .where('category', isEqualTo: category)
    //       .where('isAvailable', isEqualTo: true)
    //       .get();
    //   return snap.docs.map((d) => _fromMap(d.data())).toList();
    // } catch (_) { return byCategory(category); }
    return byCategory(category);
  }

  Future<Product?> getProduct(String id) async {
    // try {
    //   final doc = await _col.doc(id).get();
    //   if (!doc.exists) return null;
    //   return _fromMap(doc.data()!);
    // } catch (_) { return null; }
    return null;
  }

  // Run once to seed Firestore with the local product catalogue.
  Future<void> seedProducts() async {
    // final batch = FirebaseFirestore.instance.batch();
    // for (final p in allProducts) {
    //   batch.set(_col.doc(p.id), {
    //     'id': p.id, 'name': p.name, 'brand': p.brand,
    //     'category': p.category, 'size': p.size,
    //     'description': p.description, 'price': p.price,
    //     'originalPrice': p.originalPrice, 'rating': p.rating,
    //     'reviewCount': p.reviewCount, 'imageUrl': p.imageUrl,
    //     'isAvailable': p.isAvailable,
    //     'createdAt': FieldValue.serverTimestamp(),
    //   });
    // }
    // await batch.commit();
  }

  // Product _fromMap(Map<String, dynamic> d) {
  //   final cat = d['category'] as String? ?? Category.care;
  //   return Product(
  //     id: d['id'], name: d['name'], brand: d['brand'],
  //     category: cat, size: d['size'] ?? '',
  //     description: d['description'] ?? '',
  //     price: d['price'], originalPrice: d['originalPrice'],
  //     rating: (d['rating'] as num).toDouble(),
  //     reviewCount: d['reviewCount'],
  //     imageUrl: d['imageUrl'] ?? '', isAvailable: d['isAvailable'] ?? true,
  //     cardBg: _cardBg(cat),
  //   );
  // }

  // Color _cardBg(String cat) {
  //   switch (cat) {
  //     case Category.clothing:  return AppColors.catClothing;
  //     case Category.feeding:   return AppColors.catFeeding;
  //     case Category.toys:      return AppColors.catToys;
  //     case Category.strollers: return AppColors.catGear;
  //     case Category.nursery:   return AppColors.catNursery;
  //     default:                 return AppColors.catCare;
  //   }
  // }
}
