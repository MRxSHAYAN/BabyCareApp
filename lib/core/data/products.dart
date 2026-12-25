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
    name: 'Organic Cotton Two-Way Zip Sleepsuit',
    brand: "BURT'S BEES BABY",
    category: Category.clothing,
    size: '0–3 months',
    description:
        'GOTS-certified combed organic cotton footed romper with diagonal '
        'two-way zipper for easy nighttime diaper changes and fold-over mitts.',
    price: 2200,
    originalPrice: 2600,
    rating: 4.9,
    reviewCount: 342,
    imageUrl:
        'https://placehold.co/600x600/F3E8FF/4C1D95.png?text=Organic+Cotton%0AZip+Sleepsuit',
    cardBg: AppColors.catClothing,
  ),

  Product(
    id: 'p002',
    name: 'Bamboo Long-Sleeve Bodysuit (3-Pack)',
    brand: "CARTER'S",
    category: Category.clothing,
    size: '3–6 months',
    description:
        'Breathable bamboo-viscose bodysuits with lap shoulders and nickel-free '
        'snaps. Naturally thermo-regulating for sensitive newborn skin.',
    price: 1850,
    rating: 4.7,
    reviewCount: 215,
    imageUrl:
        'https://placehold.co/600x600/F3E8FF/4C1D95.png?text=Bamboo+Bodysuit%0A(3-Pack)',
    cardBg: AppColors.catClothing,
  ),

  Product(
    id: 'p003',
    name: '1.0 TOG Breathable Muslin Sleep Sack',
    brand: 'HALO',
    category: Category.clothing,
    size: '6–18 months',
    description:
        'Hip-healthy wearable blanket with wide leg room and inverted zipper '
        'for safe, blanket-free crib sleep. Machine washable.',
    price: 3900,
    originalPrice: 4500,
    rating: 4.8,
    reviewCount: 196,
    imageUrl:
        'https://placehold.co/600x600/F3E8FF/4C1D95.png?text=Muslin+Sleep%0ASack+1.0+TOG',
    cardBg: AppColors.catClothing,
  ),

  Product(
    id: 'p004',
    name: 'Scratch-Free Mittens & Beanie Set',
    brand: 'MOTHERCARE',
    category: Category.clothing,
    size: 'Newborn',
    description:
        'Soft interlocking cotton newborn hat and elasticized scratch mittens '
        'that stay put to protect delicate facial skin.',
    price: 680,
    rating: 4.6,
    reviewCount: 112,
    imageUrl:
        'https://placehold.co/600x600/F3E8FF/4C1D95.png?text=Mittens+%26%0ABeanie+Set',
    cardBg: AppColors.catClothing,
  ),

  // ── Feeding Essentials ────────────────────────────────────────────────────

  Product(
    id: 'p005',
    name: 'Anti-Colic Glass Baby Bottle (240 ml)',
    brand: "DR. BROWN'S",
    category: Category.feeding,
    size: '240 ml',
    description:
        'Borosilicate glass bottle with internal vent system to reduce gas, '
        'colic, and reflux. Slow-flow silicone nipple, BPA-free.',
    price: 2450,
    originalPrice: 2800,
    rating: 4.9,
    reviewCount: 528,
    imageUrl:
        'https://placehold.co/600x600/FEF3C7/92400E.png?text=Anti-Colic+Glass%0ABottle+240ml',
    cardBg: AppColors.catFeeding,
  ),

  Product(
    id: 'p006',
    name: 'UV-C Portable Bottle Sterilizer',
    brand: 'PHILIPS AVENT',
    category: Category.feeding,
    size: 'Universal',
    description:
        'Cordless 3-minute sterilization cycle eliminating 99.9% of bacteria '
        'on nipples, pacifiers, and teething rings.',
    price: 11500,
    originalPrice: 13200,
    rating: 4.7,
    reviewCount: 158,
    imageUrl:
        'https://placehold.co/600x600/FEF3C7/92400E.png?text=UV-C+Bottle%0ASterilizer',
    cardBg: AppColors.catFeeding,
  ),

  Product(
    id: 'p007',
    name: 'Food-Grade Silicone Suction Plate & Spoon',
    brand: 'EZPZ',
    category: Category.feeding,
    size: '6+ months',
    description:
        'Mat-base divided plate that grips highchair trays to prevent spills. '
        'Includes soft-tip training spoon; dishwasher safe.',
    price: 2900,
    rating: 4.7,
    reviewCount: 203,
    imageUrl:
        'https://placehold.co/600x600/FEF3C7/92400E.png?text=Silicone+Plate%0A%26+Spoon',
    cardBg: AppColors.catFeeding,
  ),

  Product(
    id: 'p008',
    name: 'Digital Bottle Warmer & Defroster',
    brand: 'TOMMEE TIPPEE',
    category: Category.feeding,
    size: 'Universal',
    description:
        'Gentle water-bath warming preserves breastmilk nutrients without '
        'hotspots. Auto shut-off timer and keep-warm setting.',
    price: 5400,
    originalPrice: 6200,
    rating: 4.6,
    reviewCount: 184,
    imageUrl:
        'https://placehold.co/600x600/FEF3C7/92400E.png?text=Digital+Bottle%0AWarmer',
    cardBg: AppColors.catFeeding,
  ),

  // ── Baby Toys ─────────────────────────────────────────────────────────────

  Product(
    id: 'p009',
    name: 'Food-Grade Silicone Teething Rings (3-Pack)',
    brand: 'NUBY',
    category: Category.toys,
    size: '3+ months',
    description:
        'Textured multi-surface silicone teethers designed to soothe sore gums. '
        'Freezer-safe, easy-grip rings, 100% BPA-free.',
    price: 1250,
    originalPrice: 1500,
    rating: 4.8,
    reviewCount: 319,
    imageUrl:
        'https://placehold.co/600x600/FCE7F3/9D174D.png?text=Silicone+Teething%0ARings+(3-Pack)',
    cardBg: AppColors.catToys,
  ),

  Product(
    id: 'p010',
    name: 'Sensory Tummy Time Activity Gym',
    brand: 'TINY LOVE',
    category: Category.toys,
    size: '0–12 months',
    description:
        'Foldable play mat with 5 detachable sensory toys, safe mirror, and '
        'crinkle book to build neck and core strength.',
    price: 3800,
    originalPrice: 4400,
    rating: 4.8,
    reviewCount: 298,
    imageUrl:
        'https://placehold.co/600x600/FCE7F3/9D174D.png?text=Tummy+Time%0AActivity+Gym',
    cardBg: AppColors.catToys,
  ),

  Product(
    id: 'p011',
    name: 'High-Contrast Newborn Rattle Set',
    brand: 'FISHER-PRICE',
    category: Category.toys,
    size: '0–6 months',
    description:
        'Black-and-white visual stimulation rattles with gentle chimes safe '
        'for infant hearing. Lightweight ergonomic grip.',
    price: 1150,
    rating: 4.7,
    reviewCount: 412,
    imageUrl:
        'https://placehold.co/600x600/FCE7F3/9D174D.png?text=High-Contrast%0ARattle+Set',
    cardBg: AppColors.catToys,
  ),

  Product(
    id: 'p012',
    name: 'Natural Rubber Teething Toy',
    brand: 'SOPHIE LA GIRAFE',
    category: Category.toys,
    size: '0+ months',
    description:
        '100% natural Hevea rubber teether painted with food-grade pigments. '
        'Soft squeaker encourages auditory awareness.',
    price: 3400,
    originalPrice: 3900,
    rating: 4.9,
    reviewCount: 487,
    imageUrl:
        'https://placehold.co/600x600/FCE7F3/9D174D.png?text=Natural+Rubber%0ATeething+Toy',
    cardBg: AppColors.catToys,
  ),

  // ── Baby Care & Healthcare ────────────────────────────────────────────────

  Product(
    id: 'p013',
    name: 'Non-Contact Forehead Thermometer',
    brand: 'BRAUN',
    category: Category.care,
    size: '0+ months',
    description:
        '1-second infrared fever scan with color-coded backlit display, '
        'silent night mode, and 30-reading memory.',
    price: 6400,
    originalPrice: 7200,
    rating: 4.9,
    reviewCount: 542,
    imageUrl:
        'https://placehold.co/600x600/DCFCE7/166534.png?text=Forehead%0AThermometer',
    cardBg: AppColors.catCare,
  ),

  Product(
    id: 'p014',
    name: 'Electric Nasal Aspirator',
    brand: 'FRIDA BABY',
    category: Category.care,
    size: '0–3 years',
    description:
        'Hospital-grade whisper-quiet suction with 3 silicone tips, '
        'BPA-free collection cup, and dishwasher-safe parts.',
    price: 4950,
    originalPrice: 5600,
    rating: 4.7,
    reviewCount: 318,
    imageUrl:
        'https://placehold.co/600x600/DCFCE7/166534.png?text=Electric+Nasal%0AAspirator',
    cardBg: AppColors.catCare,
  ),

  Product(
    id: 'p015',
    name: 'Rounded-Tip Baby Nail Care Kit',
    brand: 'PIGEON',
    category: Category.care,
    size: '0–24 months',
    description:
        '4-piece grooming set with curved safety scissors, clippers, '
        'glass file, and protective travel case.',
    price: 1650,
    originalPrice: 1950,
    rating: 4.7,
    reviewCount: 129,
    imageUrl:
        'https://placehold.co/600x600/DCFCE7/166534.png?text=Baby+Nail%0ACare+Kit',
    cardBg: AppColors.catCare,
  ),

  Product(
    id: 'p016',
    name: 'Zinc Oxide Diaper Rash Barrier Cream',
    brand: "BOUDREAUX'S",
    category: Category.care,
    size: '113 g',
    description:
        'Fragrance-free 40% zinc oxide paste that soothes redness on contact '
        'and seals out wetness overnight.',
    price: 1850,
    rating: 4.9,
    reviewCount: 612,
    imageUrl:
        'https://placehold.co/600x600/DCFCE7/166534.png?text=Diaper+Rash%0ABarrier+Cream',
    cardBg: AppColors.catCare,
  ),

  Product(
    id: 'p017',
    name: '99% Water Sensitive Baby Wipes (6-Pack)',
    brand: 'WATERWIPES',
    category: Category.care,
    size: '360 wipes',
    description:
        'Plant-based biodegradable wipes formulated for eczema-prone and '
        'newborn skin with zero artificial fragrance.',
    price: 3600,
    originalPrice: 4100,
    rating: 4.8,
    reviewCount: 489,
    imageUrl:
        'https://placehold.co/600x600/DCFCE7/166534.png?text=99%25+Water%0ABaby+Wipes',
    cardBg: AppColors.catCare,
  ),

  // ── Strollers & Gear ──────────────────────────────────────────────────────

  Product(
    id: 'p018',
    name: 'Ultra-Compact Cabin Stroller',
    brand: 'BUGABOO',
    category: Category.strollers,
    size: '6 months–22 kg',
    description:
        'One-hand fold stroller with all-wheel suspension, UPF 50+ canopy, '
        'and lockable swivel front wheels.',
    price: 46500,
    originalPrice: 52000,
    rating: 4.8,
    reviewCount: 142,
    imageUrl:
        'https://placehold.co/600x600/DBEAFE/1E40AF.png?text=Ultra-Compact%0ACabin+Stroller',
    cardBg: AppColors.catGear,
  ),

  Product(
    id: 'p019',
    name: 'Rear-Facing Infant Car Seat',
    brand: 'GRACO',
    category: Category.strollers,
    size: '0–13 kg',
    description:
        'SnugLock installation in under 60 seconds with side-impact protection, '
        '3-position recline, and washable infant insert.',
    price: 19500,
    rating: 4.7,
    reviewCount: 176,
    imageUrl:
        'https://placehold.co/600x600/DBEAFE/1E40AF.png?text=Infant%0ACar+Seat',
    cardBg: AppColors.catGear,
  ),

  Product(
    id: 'p020',
    name: 'Ergonomic Mesh Baby Carrier',
    brand: 'ERGOBABY',
    category: Category.strollers,
    size: '3.2–20 kg',
    description:
        '4-position lumbar-support carrier maintaining the M-position for hip '
        'health. Breathable mesh panel and UPF sun hood.',
    price: 18900,
    originalPrice: 21500,
    rating: 4.9,
    reviewCount: 284,
    imageUrl:
        'https://placehold.co/600x600/DBEAFE/1E40AF.png?text=Ergonomic+Mesh%0ABaby+Carrier',
    cardBg: AppColors.catGear,
  ),

  // ── Nursery ───────────────────────────────────────────────────────────────

  Product(
    id: 'p021',
    name: 'Cool-Mist Ultrasonic Humidifier',
    brand: 'FRIDA BABY',
    category: Category.nursery,
    size: '2 L tank',
    description:
        'Whisper-quiet nursery humidifier runs up to 24 hours to ease congestion. '
        'Auto shut-off and optional soft night glow.',
    price: 7800,
    rating: 4.7,
    reviewCount: 234,
    imageUrl:
        'https://placehold.co/600x600/E0E7FF/3730A3.png?text=Cool-Mist%0AHumidifier',
    cardBg: AppColors.catNursery,
  ),

  Product(
    id: 'p022',
    name: 'HD Video Baby Monitor with Room Temp',
    brand: 'VTECH',
    category: Category.nursery,
    size: '300 m range',
    description:
        'Full-colour 2.8" display with infrared night vision, two-way audio, '
        'lullaby player, and room temperature alerts.',
    price: 8900,
    originalPrice: 9900,
    rating: 4.7,
    reviewCount: 214,
    imageUrl:
        'https://placehold.co/600x600/E0E7FF/3730A3.png?text=HD+Video%0ABaby+Monitor',
    cardBg: AppColors.catNursery,
  ),

  Product(
    id: 'p023',
    name: 'Breathable Mesh Co-Sleeper Crib',
    brand: 'CHICCO',
    category: Category.nursery,
    size: 'Up to 9 kg',
    description:
        'Lightweight bedside crib with drop-down side and full mesh panels for '
        'safe airflow. Mattress and fitted sheet included.',
    price: 12500,
    originalPrice: 14500,
    rating: 4.8,
    reviewCount: 128,
    imageUrl:
        'https://placehold.co/600x600/E0E7FF/3730A3.png?text=Mesh+Co-Sleeper%0ACrib',
    cardBg: AppColors.catNursery,
  ),

  Product(
    id: 'p024',
    name: 'White Noise & Smart Night Light',
    brand: 'HATCH',
    category: Category.nursery,
    size: 'App-enabled',
    description:
        'Colour-changing night light with 11 soothing soundscapes, toddler lock, '
        'and sleep schedule controls via mobile app.',
    price: 6200,
    rating: 4.8,
    reviewCount: 365,
    imageUrl:
        'https://placehold.co/600x600/E0E7FF/3730A3.png?text=White+Noise%0ANight+Light',
    cardBg: AppColors.catNursery,
  ),

  // ── Baby Shoes ────────────────────────────────────────────────────────────

  Product(
    id: 'p025',
    name: 'Soft Sole Leather Crib Booties',
    brand: 'ROBEEZ',
    category: Category.shoes,
    size: '0–6 months',
    description:
        'Non-slip suede sole mimicking barefoot movement with elasticized ankle '
        'stay-on fit for pre-walkers.',
    price: 1450,
    originalPrice: 1750,
    rating: 4.8,
    reviewCount: 267,
    imageUrl:
        'https://placehold.co/600x600/F3E8FF/4C1D95.png?text=Leather+Crib%0ABooties',
    cardBg: AppColors.catClothing,
  ),

  Product(
    id: 'p026',
    name: 'Hand-Stitched Leather Moccasins',
    brand: 'FRESHLY PICKED',
    category: Category.shoes,
    size: '3–6 months',
    description:
        'Genuine leather moccasins with flexible sole supporting natural foot '
        'development and stretch opening for easy dressing.',
    price: 2200,
    rating: 4.9,
    reviewCount: 193,
    imageUrl:
        'https://placehold.co/600x600/F3E8FF/4C1D95.png?text=Leather%0AMoccasins',
    cardBg: AppColors.catClothing,
  ),

  Product(
    id: 'p027',
    name: 'Anti-Slip Knit Sock Shoes',
    brand: 'STERNTALER',
    category: Category.shoes,
    size: '6–12 months',
    description:
        'Cotton-rich sock-style shoes with grippy rubber sole dots and wide toe '
        'box. Machine washable at 30°C.',
    price: 820,
    originalPrice: 980,
    rating: 4.6,
    reviewCount: 142,
    imageUrl:
        'https://placehold.co/600x600/F3E8FF/4C1D95.png?text=Anti-Slip+Knit%0ASock+Shoes',
    cardBg: AppColors.catClothing,
  ),

  Product(
    id: 'p028',
    name: 'Canvas First Walker Shoes',
    brand: 'CLARKS',
    category: Category.shoes,
    size: '12–18 months',
    description:
        'Podiatrist-approved first walker with flexible rubber sole and wide toe '
        'box. Velcro closure and anatomical inner sole.',
    price: 2800,
    originalPrice: 3200,
    rating: 4.7,
    reviewCount: 219,
    imageUrl:
        'https://placehold.co/600x600/F3E8FF/4C1D95.png?text=Canvas+First%0AWalker+Shoes',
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
