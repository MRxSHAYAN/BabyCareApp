import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:babycare/core/data/products.dart';
import 'package:babycare/core/data/profile.dart';

class ApiService {
  // Fetch up to 20 products from DummyJSON and map them to our Product model.
  Future<List<Product>> fetchProducts() async {
    try {
      final response = await http.get(
        Uri.parse('https://dummyjson.com/products?limit=20&skip=0'),
      );

      if (response.statusCode != 200) return [];

      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final list = data['products'] as List<dynamic>;

      return list.map((json) => _mapProduct(json as Map<String, dynamic>)).toList();
    } catch (_) {
      return [];
    }
  }

  // Fetch user profile from DummyJSON.
  Future<UserProfile?> fetchUser() async {
    try {
      final response = await http.get(
        Uri.parse('https://dummyjson.com/users/1'),
      );

      if (response.statusCode != 200) return null;

      final json = jsonDecode(response.body) as Map<String, dynamic>;
      return _mapUser(json);
    } catch (_) {
      return null;
    }
  }

  // Map a DummyJSON product JSON to our Product model.
  Product _mapProduct(Map<String, dynamic> json) {
    final id = 'api_${json['id']}';
    final name = (json['title'] as String? ?? 'Unknown Product');
    final brand = (json['brand'] as String?) ?? (json['category'] as String? ?? 'Generic');
    final category = _mapCategory(json['category'] as String? ?? '');
    final priceUsd = (json['price'] as num?)?.toDouble() ?? 0.0;
    final priceInPkr = (priceUsd * 280).toInt();
    final rating = (json['rating'] as num?)?.toDouble() ?? 4.0;
    final stock = (json['stock'] as num?)?.toInt() ?? 0;
    final imageUrl = json['thumbnail'] as String? ?? '';

    return Product(
      id: id,
      name: name,
      brand: brand.toUpperCase(),
      category: category,
      size: 'Standard',
      description: json['description'] as String? ?? '',
      price: priceInPkr,
      rating: rating,
      reviewCount: 0,
      imageUrl: imageUrl,
      isAvailable: stock > 0,
      cardBg: _cardBgForCategory(category),
    );
  }

  // Map DummyJSON category strings to our Category constants.
  String _mapCategory(String raw) {
    final lower = raw.toLowerCase();
    if (lower.contains('cloth') || lower.contains('shirt') || lower.contains('dress') || lower.contains('top')) {
      return Category.clothing;
    }
    if (lower.contains('food') || lower.contains('grocerie') || lower.contains('feed')) {
      return Category.feeding;
    }
    if (lower.contains('toy') || lower.contains('sport') || lower.contains('game')) {
      return Category.toys;
    }
    if (lower.contains('skin') || lower.contains('beauty') || lower.contains('care') || lower.contains('fragranc')) {
      return Category.care;
    }
    if (lower.contains('furni') || lower.contains('home') || lower.contains('decor')) {
      return Category.nursery;
    }
    if (lower.contains('vehicle') || lower.contains('automotive')) {
      return Category.strollers;
    }
    return Category.care;
  }

  // Pick a card background color based on our category.
  Color _cardBgForCategory(String category) {
    switch (category) {
      case Category.clothing:
        return const Color(0xFFEBF0FB);
      case Category.feeding:
        return const Color(0xFFE9F5EE);
      case Category.toys:
        return const Color(0xFFFEF7E6);
      case Category.strollers:
        return const Color(0xFFE6F4FB);
      case Category.nursery:
        return const Color(0xFFF0EEF8);
      default:
        return const Color(0xFFFDF0F0);
    }
  }

  // Map DummyJSON user JSON to our UserProfile model.
  UserProfile _mapUser(Map<String, dynamic> json) {
    final firstName = json['firstName'] as String? ?? '';
    final lastName = json['lastName'] as String? ?? '';
    final fullName = '$firstName $lastName'.trim();
    final username = json['username'] as String? ?? '';
    final email = json['email'] as String? ?? '';
    final phone = json['phone'] as String? ?? '';
    final image = json['image'] as String?;
    final address = json['address'] as Map<String, dynamic>?;
    final city = address?['city'] as String? ?? '';
    final street = address?['address'] as String? ?? '';

    return UserProfile(
      fullName: fullName.isNotEmpty ? fullName : 'User',
      username: username,
      email: email,
      phone: phone,
      city: city,
      address: street,
      networkImageUrl: image,
    );
  }
}
