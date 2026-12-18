import 'package:flutter/material.dart';
import 'package:babycare/app/theme/app_colors.dart';

// ── Category constants ────────────────────────────────────────────────────────
// Using plain strings so these map directly to a Firestore 'category' field.

class Category {
  static const String clothing  = 'Baby Clothing';
  static const String feeding   = 'Feeding Essentials';
  static const String toys      = 'Baby Toys';
  static const String care      = 'Baby Care';
  static const String strollers = 'Strollers & Gear';
  static const String nursery   = 'Nursery';
  static const String shoes     = 'Baby Shoes';
}

// ── Product model ─────────────────────────────────────────────────────────────
// Fields are named to match a Firestore document schema directly.
// 'cardBg' is a UI-only helper and would not live in Firestore —
// the Firestore version would derive it from category.

class Product {
  final String id;
  final String name;
  final String brand;
  final String category;
  final String size;      // e.g. "200 ml", "0–3 months", "One Size"
  final String description;
  final int price;        // PKR, integer — avoids floating point currency issues
  final int? originalPrice; // non-null means there is an active discount
  final double rating;
  final int reviewCount;
  final String imageUrl;
  final bool isAvailable;
  final Color cardBg;     // tint colour used behind product image on cards

  const Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.category,
    required this.size,
    required this.description,
    required this.price,
    this.originalPrice,
    required this.rating,
    required this.reviewCount,
    required this.imageUrl,
    this.isAvailable = true,
    required this.cardBg,
  });

  // Formatted helpers used by UI widgets.
  String get formattedPrice => 'PKR ${_fmt(price)}';
  String get formattedOriginal =>
      originalPrice != null ? 'PKR ${_fmt(originalPrice!)}' : '';

  int get discountPercent {
    if (originalPrice == null || originalPrice! <= price) return 0;
    return (((originalPrice! - price) / originalPrice!) * 100).round();
  }

  String get discountLabel =>
      discountPercent > 0 ? '$discountPercent% OFF' : '';

  static String _fmt(int n) {
    // e.g. 1850 → "1,850"
    final s = n.toString();
    if (s.length <= 3) return s;
    final buf = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write(',');
      buf.write(s[i]);
    }
    return buf.toString();
  }
}

// ── Catalogue ─────────────────────────────────────────────────────────────────
// 28 products across 7 categories. All prices in PKR.
// Image URLs are real Pexels photos of baby/product subjects.

const List<Product> allProducts = [

  // ── Baby Clothing ─────────────────────────────────────────────────────────

  Product(
    id: 'p001',
    name: 'Soft Cotton Baby Romper',
    brand: "CARTER'S",
    category: Category.clothing,
    size: '0–3 months',
    description:
        'Ultra-soft 100% cotton romper with snap closures for easy dressing. '
        'Machine washable, pre-shrunk fabric. Gentle on newborn skin.',
    price: 1200,
    originalPrice: 1500,
    rating: 4.8,
    reviewCount: 312,
    imageUrl:
        'https://images.pexels.com/photos/35537/child-children-girl-happy.jpg'
        '?auto=compress&cs=tinysrgb&w=600',
    cardBg: AppColors.catClothing,
  ),

  Product(
    id: 'p002',
    name: 'Organic Cotton Sleep Suit',
    brand: 'MOTHERCARE',
    category: Category.clothing,
    size: '3–6 months',
    description:
        'GOTS-certified organic cotton sleepsuit with built-in scratch mitts. '
        'Anti-pilling finish stays soft wash after wash.',
    price: 1650,
    rating: 4.7,
    reviewCount: 198,
    imageUrl:
        'https://images.pexels.com/photos/35537/child-children-girl-happy.jpg'
        '?auto=compress&cs=tinysrgb&w=600',
    cardBg: AppColors.catClothing,
  ),

  Product(
    id: 'p003',
    name: 'Fleece Hooded Baby Jacket',
    brand: 'H&M',
    category: Category.clothing,
    size: '6–9 months',
    description:
        'Warm and lightweight fleece jacket with full-zip front and hood. '
        'Side pockets, contrast colour lining, machine washable.',
    price: 1900,
    originalPrice: 2400,
    rating: 4.6,
    reviewCount: 145,
    imageUrl:
        'https://images.pexels.com/photos/35537/child-children-girl-happy.jpg'
        '?auto=compress&cs=tinysrgb&w=600',
    cardBg: AppColors.catClothing,
  ),

  Product(
    id: 'p004',
    name: 'Knit Baby Mittens & Booties Set',
    brand: 'NEXT',
    category: Category.clothing,
    size: 'Newborn',
    description:
        'Matching set of soft knit mittens and booties with elasticated cuffs. '
        'Keeps tiny fingers and toes warm.',
    price: 580,
    rating: 4.5,
    reviewCount: 89,
    imageUrl:
        'https://images.pexels.com/photos/35537/child-children-girl-happy.jpg'
        '?auto=compress&cs=tinysrgb&w=600',
    cardBg: AppColors.catClothing,
  ),

  // ── Feeding Essentials ────────────────────────────────────────────────────

  Product(
    id: 'p005',
    name: 'Anti-Colic Feeding Bottle',
    brand: 'PHILIPS AVENT',
    category: Category.feeding,
    size: '260 ml',
    description:
        'AirFree vent keeps nipple full of milk, reducing colic and discomfort. '
        'BPA-free, wide neck for easy cleaning. Dishwasher safe.',
    price: 1450,
    originalPrice: 1700,
    rating: 4.9,
    reviewCount: 524,
    imageUrl:
        'https://images.pexels.com/photos/3662667/pexels-photo-3662667.jpeg'
        '?auto=compress&cs=tinysrgb&w=600',
    cardBg: AppColors.catFeeding,
  ),

  Product(
    id: 'p006',
    name: 'Infant Formula Stage 1',
    brand: 'NAN',
    category: Category.feeding,
    size: '400 g',
    description:
        'Complete nutrition for newborns from 0–6 months. '
        'Enriched with DHA, ARA, and prebiotics to support brain and immune development.',
    price: 2200,
    originalPrice: 2500,
    rating: 4.7,
    reviewCount: 387,
    imageUrl:
        'https://images.pexels.com/photos/3993449/pexels-photo-3993449.jpeg'
        '?auto=compress&cs=tinysrgb&w=600',
    cardBg: AppColors.catFeeding,
  ),

  Product(
    id: 'p007',
    name: 'Silicone Feeding Spoon Set',
    brand: 'CHICCO',
    category: Category.feeding,
    size: '4 pcs',
    description:
        'Soft-tip silicone spoons with ergonomic handle. '
        'Heat-sensitive colour change signals food is too hot. BPA-free.',
    price: 650,
    rating: 4.6,
    reviewCount: 203,
    imageUrl:
        'https://images.pexels.com/photos/3737589/pexels-photo-3737589.jpeg'
        '?auto=compress&cs=tinysrgb&w=600',
    cardBg: AppColors.catFeeding,
  ),

  Product(
    id: 'p008',
    name: 'Baby Fruit Puree Pouch',
    brand: 'HEINZ',
    category: Category.feeding,
    size: '120 g × 4',
    description:
        'No added sugar or salt. First-stage puree blend of apple, pear, '
        'and banana. Recyclable pouch, resealable cap.',
    price: 480,
    rating: 4.4,
    reviewCount: 167,
    imageUrl:
        'https://images.pexels.com/photos/3993449/pexels-photo-3993449.jpeg'
        '?auto=compress&cs=tinysrgb&w=600',
    cardBg: AppColors.catFeeding,
  ),

  // ── Baby Toys ─────────────────────────────────────────────────────────────

  Product(
    id: 'p009',
    name: 'Plush Teddy Bear',
    brand: 'JELLYCAT',
    category: Category.toys,
    size: '30 cm',
    description:
        'Incredibly soft plush bear with embroidered features. '
        'Suitable from birth. Surface washable. No loose parts or button eyes.',
    price: 1800,
    originalPrice: 2200,
    rating: 4.9,
    reviewCount: 641,
    imageUrl:
        'https://images.pexels.com/photos/3662667/pexels-photo-3662667.jpeg'
        '?auto=compress&cs=tinysrgb&w=600',
    cardBg: AppColors.catToys,
  ),

  Product(
    id: 'p010',
    name: 'Baby Activity Gym',
    brand: 'TINY LOVE',
    category: Category.toys,
    size: '0–12 months',
    description:
        'Foldable play mat with 5 hanging toys, mirror, and crinkle book. '
        'Stimulates tummy time and sensory development. Machine-washable mat.',
    price: 3500,
    originalPrice: 4200,
    rating: 4.8,
    reviewCount: 298,
    imageUrl:
        'https://images.pexels.com/photos/3993449/pexels-photo-3993449.jpeg'
        '?auto=compress&cs=tinysrgb&w=600',
    cardBg: AppColors.catToys,
  ),

  Product(
    id: 'p011',
    name: 'Soft Rattle Set',
    brand: 'FISHER-PRICE',
    category: Category.toys,
    size: '3 pcs',
    description:
        'Three high-contrast rattles in different shapes and textures. '
        'Gentle sound levels safe for newborn hearing. BPA-free materials.',
    price: 1100,
    rating: 4.7,
    reviewCount: 412,
    imageUrl:
        'https://images.pexels.com/photos/3662667/pexels-photo-3662667.jpeg'
        '?auto=compress&cs=tinysrgb&w=600',
    cardBg: AppColors.catToys,
  ),

  Product(
    id: 'p012',
    name: 'Wooden Shape Sorter',
    brand: 'MELISSA & DOUG',
    category: Category.toys,
    size: '12+ months',
    description:
        'Solid wood shape sorter with 9 chunky shapes. '
        'Builds problem-solving and fine motor skills. '
        'Non-toxic, water-based paint finish.',
    price: 2100,
    originalPrice: 2500,
    rating: 4.8,
    reviewCount: 183,
    imageUrl:
        'https://images.pexels.com/photos/3993449/pexels-photo-3993449.jpeg'
        '?auto=compress&cs=tinysrgb&w=600',
    cardBg: AppColors.catToys,
  ),

  // ── Baby Care ─────────────────────────────────────────────────────────────

  Product(
    id: 'p013',
    name: 'Baby Skincare Gift Set',
    brand: "JOHNSON'S",
    category: Category.care,
    size: '5-piece set',
    description:
        'Complete newborn care kit: baby wash, lotion, shampoo, powder, and oil. '
        'Paediatrician tested, hypoallergenic, free from parabens and dyes.',
    price: 2800,
    originalPrice: 3400,
    rating: 4.9,
    reviewCount: 756,
    imageUrl:
        'https://images.pexels.com/photos/3737589/pexels-photo-3737589.jpeg'
        '?auto=compress&cs=tinysrgb&w=600',
    cardBg: AppColors.catCare,
  ),

  Product(
    id: 'p014',
    name: 'Sensitive Baby Wet Wipes',
    brand: 'HUGGIES',
    category: Category.care,
    size: '80 sheets',
    description:
        'Fragrance-free, alcohol-free wipes with aloe vera and vitamin E. '
        'Dermatologically tested for newborn skin. Resealable pack.',
    price: 750,
    originalPrice: 900,
    rating: 4.8,
    reviewCount: 892,
    imageUrl:
        'https://images.pexels.com/photos/5938567/pexels-photo-5938567.jpeg'
        '?auto=compress&cs=tinysrgb&w=600',
    cardBg: AppColors.catCare,
  ),

  Product(
    id: 'p015',
    name: 'Newborn Diapers',
    brand: 'PAMPERS',
    category: Category.care,
    size: '36 pcs · NB',
    description:
        'Ultra-thin with up to 12-hour dryness. Wetness indicator strip turns '
        'blue when wet. Soft stretch side panels fit snugly without chafing.',
    price: 1850,
    originalPrice: 2050,
    rating: 4.9,
    reviewCount: 1204,
    imageUrl:
        'https://images.pexels.com/photos/3662667/pexels-photo-3662667.jpeg'
        '?auto=compress&cs=tinysrgb&w=600',
    cardBg: AppColors.catCare,
  ),

  Product(
    id: 'p016',
    name: 'Gentle Nourishing Lotion',
    brand: 'MUSTELA',
    category: Category.care,
    size: '300 ml',
    description:
        'Clinically proven to reduce dry skin by 97% in 7 days. '
        'Fragrance-free, 99% naturally derived ingredients. '
        'Safe from first day of life.',
    price: 1950,
    rating: 4.8,
    reviewCount: 437,
    imageUrl:
        'https://images.pexels.com/photos/6621462/pexels-photo-6621462.jpeg'
        '?auto=compress&cs=tinysrgb&w=600',
    cardBg: AppColors.catCare,
  ),

  Product(
    id: 'p017',
    name: 'Tear-Free Baby Shampoo',
    brand: 'AVEENO',
    category: Category.care,
    size: '354 ml',
    description:
        'Lightly-scented oat-enriched formula. No tears promise. '
        'Sulfate-free, dermatologist recommended for sensitive scalps.',
    price: 1650,
    originalPrice: 1900,
    rating: 4.7,
    reviewCount: 318,
    imageUrl:
        'https://images.pexels.com/photos/4465124/pexels-photo-4465124.jpeg'
        '?auto=compress&cs=tinysrgb&w=600',
    cardBg: AppColors.catCare,
  ),

  // ── Strollers & Gear ──────────────────────────────────────────────────────

  Product(
    id: 'p018',
    name: 'Foldable Baby Stroller',
    brand: 'CHICCO',
    category: Category.strollers,
    size: 'Up to 15 kg',
    description:
        'Compact one-hand fold. Reversible seat, extendable canopy with UPF 50+. '
        'All-terrain wheels, front suspension. Carry weight: 7.4 kg.',
    price: 24000,
    originalPrice: 28000,
    rating: 4.8,
    reviewCount: 203,
    imageUrl:
        'https://images.pexels.com/photos/3662667/pexels-photo-3662667.jpeg'
        '?auto=compress&cs=tinysrgb&w=600',
    cardBg: AppColors.catGear,
  ),

  Product(
    id: 'p019',
    name: 'Infant Car Seat',
    brand: 'GRACO',
    category: Category.strollers,
    size: '0–13 kg',
    description:
        'Rear-facing only car seat with 3-position recline. '
        'SnugLock installation in under 60 seconds. '
        'Side impact protection and easy-clean cover.',
    price: 18500,
    rating: 4.7,
    reviewCount: 176,
    imageUrl:
        'https://images.pexels.com/photos/6621462/pexels-photo-6621462.jpeg'
        '?auto=compress&cs=tinysrgb&w=600',
    cardBg: AppColors.catGear,
  ),

  Product(
    id: 'p020',
    name: 'Baby Carrier Wrap',
    brand: 'ERGOBABY',
    category: Category.strollers,
    size: ''
        'Newborn+',
    description:
        'Breathable cotton wrap supports ergonomic M-position for hips. '
        '5.5 m length fits all body types. Machine washable.',
    price: 7500,
    originalPrice: 9000,
    rating: 4.6,
    reviewCount: 141,
    imageUrl:
        'https://images.pexels.com/photos/5938567/pexels-photo-5938567.jpeg'
        '?auto=compress&cs=tinysrgb&w=600',
    cardBg: AppColors.catGear,
  ),

  // ── Nursery ───────────────────────────────────────────────────────────────

  Product(
    id: 'p021',
    name: 'Baby Sleeping Blanket',
    brand: 'ADEN+ANAIS',
    category: Category.nursery,
    size: '120 × 120 cm',
    description:
        'Single-layer muslin swaddle blanket in GOTS-certified cotton. '
        'Breathable, pre-washed for instant softness. '
        'Multi-use: swaddle, stroller cover, play mat.',
    price: 1800,
    rating: 4.9,
    reviewCount: 589,
    imageUrl:
        'https://images.pexels.com/photos/5938567/pexels-photo-5938567.jpeg'
        '?auto=compress&cs=tinysrgb&w=600',
    cardBg: AppColors.catNursery,
  ),

  Product(
    id: 'p022',
    name: 'Digital Baby Monitor',
    brand: 'VTECH',
    category: Category.nursery,
    size: 'Digital, 300 m',
    description:
        'Full-colour 2.8" display with night vision camera. '
        'Two-way talk, lullaby player, room temperature display, '
        'and low-battery alert. DECT 6.0 secure signal.',
    price: 8500,
    originalPrice: 9500,
    rating: 4.6,
    reviewCount: 214,
    imageUrl:
        'https://images.pexels.com/photos/3737589/pexels-photo-3737589.jpeg'
        '?auto=compress&cs=tinysrgb&w=600',
    cardBg: AppColors.catNursery,
  ),

  Product(
    id: 'p023',
    name: 'Portable Baby Crib',
    brand: 'CHICCO',
    category: Category.nursery,
    size: 'Up to 9 kg',
    description:
        'Lightweight portable co-sleeper crib with mesh sides for air circulation. '
        'Folds flat for travel. Mattress and fitted sheet included.',
    price: 12000,
    originalPrice: 14500,
    rating: 4.7,
    reviewCount: 128,
    imageUrl:
        'https://images.pexels.com/photos/6621462/pexels-photo-6621462.jpeg'
        '?auto=compress&cs=tinysrgb&w=600',
    cardBg: AppColors.catNursery,
  ),

  Product(
    id: 'p024',
    name: 'White Noise Night Light',
    brand: 'HATCH',
    category: Category.nursery,
    size: 'Smart, app-enabled',
    description:
        'Colour-changing night light with 11 white noise sounds. '
        'App control for volume, colour, and schedules. '
        'Toddler lock. USB powered.',
    price: 6200,
    rating: 4.8,
    reviewCount: 365,
    imageUrl:
        'https://images.pexels.com/photos/3993449/pexels-photo-3993449.jpeg'
        '?auto=compress&cs=tinysrgb&w=600',
    cardBg: AppColors.catNursery,
  ),

  // ── Baby Shoes ────────────────────────────────────────────────────────────

  Product(
    id: 'p025',
    name: 'Soft Sole Baby Shoes',
    brand: 'ROBEEZ',
    category: Category.shoes,
    size: '0–6 months',
    description:
        'Non-slip suede sole that mimics barefoot walking. '
        'Elasticated ankle keeps shoe on securely. '
        'Machine washable, pre-walker certified.',
    price: 1200,
    originalPrice: 1500,
    rating: 4.8,
    reviewCount: 267,
    imageUrl:
        'https://images.pexels.com/photos/35537/child-children-girl-happy.jpg'
        '?auto=compress&cs=tinysrgb&w=600',
    cardBg: AppColors.catClothing,
  ),

  Product(
    id: 'p026',
    name: 'Leather Moccasin Booties',
    brand: 'FRESHLY PICKED',
    category: Category.shoes,
    size: '3–6 months',
    description:
        'Hand-stitched genuine moccasin leather. Flexible sole supports natural foot movement. '
        'Stretch opening for easy on and off.',
    price: 2200,
    rating: 4.9,
    reviewCount: 193,
    imageUrl:
        'https://images.pexels.com/photos/35537/child-children-girl-happy.jpg'
        '?auto=compress&cs=tinysrgb&w=600',
    cardBg: AppColors.catClothing,
  ),

  Product(
    id: 'p027',
    name: 'Anti-Slip Sock Shoes',
    brand: 'STERNTALER',
    category: Category.shoes,
    size: '6–12 months',
    description:
        'Thin ABS anti-slip dots on sole. Cotton-rich upper, '
        'elasticated cuff. Machine washable at 30°C. 4 colour options.',
    price: 780,
    originalPrice: 950,
    rating: 4.5,
    reviewCount: 142,
    imageUrl:
        'https://images.pexels.com/photos/35537/child-children-girl-happy.jpg'
        '?auto=compress&cs=tinysrgb&w=600',
    cardBg: AppColors.catClothing,
  ),

  Product(
    id: 'p028',
    name: 'Canvas First Walker Shoes',
    brand: 'CLARKS',
    category: Category.shoes,
    size: '12–18 months',
    description:
        'Podiatrist-approved first walker with flexible rubber sole and wide toe box. '
        'Velcro closure, anatomical inner sole.',
    price: 2800,
    originalPrice: 3200,
    rating: 4.7,
    reviewCount: 219,
    imageUrl:
        'https://images.pexels.com/photos/35537/child-children-girl-happy.jpg'
        '?auto=compress&cs=tinysrgb&w=600',
    cardBg: AppColors.catClothing,
  ),
];

// ── Filtered helpers ──────────────────────────────────────────────────────────
// Screens call these instead of filtering the list themselves.

List<Product> byCategory(String category) =>
    allProducts.where((p) => p.category == category).toList();

List<Product> get bestSellers {
  final ids = {
    'p013', 'p015', 'p005', 'p009', 'p001', 'p021',
  };
  return allProducts.where((p) => ids.contains(p.id)).toList();
}

List<Product> get popularPicks {
  final ids = {'p016', 'p017', 'p007', 'p011', 'p025'};
  return allProducts.where((p) => ids.contains(p.id)).toList();
}

List<Product> get discounted =>
    allProducts.where((p) => p.originalPrice != null).toList();
