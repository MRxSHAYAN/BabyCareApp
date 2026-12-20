import 'package:flutter/material.dart';
import 'package:babycare/app/theme/app_colors.dart';
import 'package:babycare/features/product/product_detail_screen.dart';

// ── Data models ───────────────────────────────────────────────────────────────

class _Category {
  final String name;
  final IconData icon;
  final Color bg;
  final Color fg;
  final List<_Product> products;
  const _Category({
    required this.name,
    required this.icon,
    required this.bg,
    required this.fg,
    required this.products,
  });
}

class _Product {
  final String name;
  final String brand;
  final String size;
  final String price;
  final String? originalPrice;
  final double rating;
  final String imageUrl;
  final Color bg;
  const _Product({
    required this.name,
    required this.brand,
    required this.size,
    required this.price,
    this.originalPrice,
    required this.rating,
    required this.imageUrl,
    required this.bg,
  });
}

// ── Catalogue ─────────────────────────────────────────────────────────────────

const _categories = [
  _Category(
    name: 'Baby Care',
    icon: Icons.child_care_outlined,
    bg: AppColors.catCare,
    fg: AppColors.error,
    products: [
      _Product(
        name: 'Baby Diapers',
        brand: 'PAMPERS',
        size: '36 pcs · 6–10 kg',
        price: 'PKR 1,850',
        originalPrice: 'PKR 2,050',
        rating: 4.9,
        imageUrl: 'https://images.pexels.com/photos/3662667/pexels-photo-3662667.jpeg?auto=compress&cs=tinysrgb&w=600',
        bg: AppColors.catFeeding,
      ),
      _Product(
        name: 'Sensitive Wet Wipes',
        brand: 'HUGGIES',
        size: '80 sheets',
        price: 'PKR 750',
        rating: 4.8,
        imageUrl: 'https://images.pexels.com/photos/5938567/pexels-photo-5938567.jpeg?auto=compress&cs=tinysrgb&w=600',
        bg: AppColors.catGear,
      ),
      _Product(
        name: 'Baby Cleanser',
        brand: 'MUSTELA',
        size: '200 ml',
        price: 'PKR 1,100',
        originalPrice: 'PKR 1,250',
        rating: 4.7,
        imageUrl: 'https://images.pexels.com/photos/4465124/pexels-photo-4465124.jpeg?auto=compress&cs=tinysrgb&w=600',
        bg: AppColors.catNursery,
      ),
      _Product(
        name: 'Baby Powder',
        brand: 'AVEENO',
        size: '150 g',
        price: 'PKR 980',
        rating: 4.5,
        imageUrl: 'https://images.pexels.com/photos/3993449/pexels-photo-3993449.jpeg?auto=compress&cs=tinysrgb&w=600',
        bg: AppColors.catToys,
      ),
    ],
  ),
  _Category(
    name: 'Feeding',
    icon: Icons.local_cafe_outlined,
    bg: AppColors.catFeeding,
    fg: AppColors.success,
    products: [
      _Product(
        name: 'Feeding Bottle',
        brand: 'PHILIPS AVENT',
        size: '260 ml',
        price: 'PKR 1,400',
        rating: 4.8,
        imageUrl: 'https://images.pexels.com/photos/3737589/pexels-photo-3737589.jpeg?auto=compress&cs=tinysrgb&w=600',
        bg: AppColors.catClothing,
      ),
      _Product(
        name: 'Baby Formula',
        brand: 'NAN',
        size: '400 g',
        price: 'PKR 2,200',
        originalPrice: 'PKR 2,500',
        rating: 4.6,
        imageUrl: 'https://images.pexels.com/photos/3993449/pexels-photo-3993449.jpeg?auto=compress&cs=tinysrgb&w=600',
        bg: AppColors.catFeeding,
      ),
      _Product(
        name: 'Feeding Spoon Set',
        brand: 'CHICCO',
        size: '4 pcs',
        price: 'PKR 650',
        rating: 4.4,
        imageUrl: 'https://images.pexels.com/photos/3737589/pexels-photo-3737589.jpeg?auto=compress&cs=tinysrgb&w=600',
        bg: AppColors.catToys,
      ),
    ],
  ),
  _Category(
    name: 'Clothing',
    icon: Icons.checkroom_outlined,
    bg: AppColors.catClothing,
    fg: AppColors.primaryDark,
    products: [
      _Product(
        name: 'Newborn Onesie',
        brand: 'CARTER\'S',
        size: '0–3 months',
        price: 'PKR 1,100',
        rating: 4.7,
        imageUrl: 'https://images.pexels.com/photos/5938567/pexels-photo-5938567.jpeg?auto=compress&cs=tinysrgb&w=600',
        bg: AppColors.catClothing,
      ),
      _Product(
        name: 'Cotton Sleep Suit',
        brand: 'MOTHERCARE',
        size: '3–6 months',
        price: 'PKR 1,350',
        originalPrice: 'PKR 1,600',
        rating: 4.6,
        imageUrl: 'https://images.pexels.com/photos/6621462/pexels-photo-6621462.jpeg?auto=compress&cs=tinysrgb&w=600',
        bg: AppColors.catNursery,
      ),
      _Product(
        name: 'Knit Mittens',
        brand: 'H&M',
        size: 'Newborn',
        price: 'PKR 420',
        rating: 4.3,
        imageUrl: 'https://images.pexels.com/photos/5938567/pexels-photo-5938567.jpeg?auto=compress&cs=tinysrgb&w=600',
        bg: AppColors.catClothing,
      ),
    ],
  ),
  _Category(
    name: 'Toys',
    icon: Icons.toys_outlined,
    bg: AppColors.catToys,
    fg: AppColors.warning,
    products: [
      _Product(
        name: 'Soft Rattle Set',
        brand: 'FISHER-PRICE',
        size: '3 pcs',
        price: 'PKR 1,200',
        rating: 4.8,
        imageUrl: 'https://images.pexels.com/photos/3662667/pexels-photo-3662667.jpeg?auto=compress&cs=tinysrgb&w=600',
        bg: AppColors.catToys,
      ),
      _Product(
        name: 'Activity Gym',
        brand: 'TINY LOVE',
        size: '0–12 months',
        price: 'PKR 3,500',
        originalPrice: 'PKR 4,200',
        rating: 4.9,
        imageUrl: 'https://images.pexels.com/photos/3993449/pexels-photo-3993449.jpeg?auto=compress&cs=tinysrgb&w=600',
        bg: AppColors.catFeeding,
      ),
    ],
  ),
  _Category(
    name: 'Nursery',
    icon: Icons.bed_outlined,
    bg: AppColors.catNursery,
    fg: AppColors.primaryDark,
    products: [
      _Product(
        name: 'Cotton Swaddle',
        brand: 'ADEN+ANAIS',
        size: '120 × 120 cm',
        price: 'PKR 1,800',
        rating: 4.9,
        imageUrl: 'https://images.pexels.com/photos/5938567/pexels-photo-5938567.jpeg?auto=compress&cs=tinysrgb&w=600',
        bg: AppColors.catNursery,
      ),
      _Product(
        name: 'Baby Monitor',
        brand: 'VTech',
        size: 'Digital',
        price: 'PKR 8,500',
        originalPrice: 'PKR 9,500',
        rating: 4.6,
        imageUrl: 'https://images.pexels.com/photos/3737589/pexels-photo-3737589.jpeg?auto=compress&cs=tinysrgb&w=600',
        bg: AppColors.catClothing,
      ),
    ],
  ),
  _Category(
    name: 'Baby Gear',
    icon: Icons.stroller_outlined,
    bg: AppColors.catGear,
    fg: AppColors.primary,
    products: [
      _Product(
        name: 'Lightweight Stroller',
        brand: 'CHICCO',
        size: 'Up to 15 kg',
        price: 'PKR 24,000',
        originalPrice: 'PKR 28,000',
        rating: 4.8,
        imageUrl: 'https://images.pexels.com/photos/3662667/pexels-photo-3662667.jpeg?auto=compress&cs=tinysrgb&w=600',
        bg: AppColors.catGear,
      ),
      _Product(
        name: 'Car Seat',
        brand: 'GRACO',
        size: '0–18 months',
        price: 'PKR 18,500',
        rating: 4.7,
        imageUrl: 'https://images.pexels.com/photos/6621462/pexels-photo-6621462.jpeg?auto=compress&cs=tinysrgb&w=600',
        bg: AppColors.catNursery,
      ),
    ],
  ),
];

// ── Screen ────────────────────────────────────────────────────────────────────

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  int _selected = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Page title ──────────────────────────
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 18, 20, 16),
              child: Text(
                'Categories',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: AppColors.text,
                  letterSpacing: -0.5,
                ),
              ),
            ),

            // ── Horizontal category filter ───────────
            SizedBox(
              height: 38,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                scrollDirection: Axis.horizontal,
                itemCount: _categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (_, i) {
                  final active = i == _selected;
                  final cat = _categories[i];
                  return GestureDetector(
                    onTap: () => setState(() => _selected = i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 0),
                      decoration: BoxDecoration(
                        color: active ? AppColors.primary : AppColors.surface,
                        borderRadius: BorderRadius.circular(19),
                        border: Border.all(
                          color: active ? AppColors.primary : AppColors.border,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            cat.icon,
                            size: 14,
                            color: active
                                ? AppColors.surface
                                : AppColors.secondaryText,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            cat.name,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: active ? AppColors.surface : AppColors.text,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 16),

            // ── Product list ─────────────────────────
            Expanded(
              child: _ProductList(
                key: ValueKey(_selected),
                products: _categories[_selected].products,
                categoryName: _categories[_selected].name,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Using a separate widget with a ValueKey so the list rebuilds
// and scrolls back to top when the category changes.
class _ProductList extends StatelessWidget {
  final List<_Product> products;
  final String categoryName;
  const _ProductList(
      {super.key, required this.products, required this.categoryName});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      itemCount: products.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (_, i) => _ProductRow(
        p: products[i],
        categoryName: categoryName,
      ),
    );
  }
}

// ── Product row card ──────────────────────────────────────────────────────────
// Horizontal layout: image on left, info on right.
// No fixed height — content drives the size, so there's no overflow.

class _ProductRow extends StatefulWidget {
  final _Product p;
  final String categoryName;
  const _ProductRow({required this.p, required this.categoryName});

  @override
  State<_ProductRow> createState() => _ProductRowState();
}

class _ProductRowState extends State<_ProductRow> {
  bool _wishlisted = false;

  @override
  Widget build(BuildContext context) {
    final p = widget.p;

    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProductDetailScreen(
              name: p.name,
              brand: p.brand,
              price: p.price,
              imageUrl: p.imageUrl,
              tint: p.bg,
            ),
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Product image ──────────────────────
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      width: 100,
                      height: 100,
                      color: p.bg,
                      child: Image.network(
                        p.imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Icon(
                          Icons.inventory_2_outlined,
                          color: p.bg,
                          size: 32,
                        ),
                      ),
                    ),
                  ),
                  if (p.originalPrice != null)
                    Positioned(
                      top: 6,
                      left: 6,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.discount,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: const Text(
                          'SALE',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 8,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 14),

              // ── Product info ───────────────────────
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Brand
                    Text(
                      p.brand,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                        letterSpacing: 0.6,
                      ),
                    ),
                    const SizedBox(height: 3),

                    // Name
                    Text(
                      p.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColors.text,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 4),

                    // Size
                    Text(
                      p.size,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.secondaryText,
                      ),
                    ),
                    const SizedBox(height: 8),

                    // Rating row
                    Row(
                      children: [
                        const Icon(Icons.star_rounded,
                            size: 13, color: AppColors.rating),
                        const SizedBox(width: 3),
                        Text(
                          p.rating.toString(),
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.text,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    // Price + add button
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Price column — stacked if there's an original price
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              p.price,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: AppColors.text,
                              ),
                            ),
                            if (p.originalPrice != null)
                              Text(
                                p.originalPrice!,
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: AppColors.hintText,
                                  decoration: TextDecoration.lineThrough,
                                ),
                              ),
                          ],
                        ),

                        // Action buttons
                        Row(
                          children: [
                            // Wishlist
                            GestureDetector(
                              onTap: () =>
                                  setState(() => _wishlisted = !_wishlisted),
                              child: AnimatedSwitcher(
                                duration: const Duration(milliseconds: 200),
                                child: Icon(
                                  _wishlisted
                                      ? Icons.favorite_rounded
                                      : Icons.favorite_border_rounded,
                                  key: ValueKey(_wishlisted),
                                  size: 20,
                                  color: _wishlisted
                                      ? AppColors.error
                                      : AppColors.hintText,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            // Add to cart
                            Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(Icons.add_rounded,
                                  color: AppColors.surface, size: 18),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
