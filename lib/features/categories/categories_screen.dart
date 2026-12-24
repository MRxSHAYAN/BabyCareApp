import 'package:flutter/material.dart';
import 'package:babycare/app/theme/app_colors.dart';
import 'package:babycare/core/data/app_state.dart';
import 'package:babycare/core/data/products.dart';
import 'package:babycare/features/product/product_detail_screen.dart';

class CategoriesScreen extends StatefulWidget {
  final AppState? appState;
  const CategoriesScreen({super.key, this.appState});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  int _selected = 0;

  // All 7 categories with icons and color accents.
  static const _cats = [
    _Cat(name: 'Baby Care',   icon: Icons.child_care_outlined,   bg: AppColors.catCare,     fg: AppColors.error,        category: Category.care),
    _Cat(name: 'Feeding',     icon: Icons.local_cafe_outlined,   bg: AppColors.catFeeding,  fg: AppColors.success,      category: Category.feeding),
    _Cat(name: 'Clothing',    icon: Icons.checkroom_outlined,    bg: AppColors.catClothing, fg: AppColors.primaryDark,  category: Category.clothing),
    _Cat(name: 'Toys',        icon: Icons.toys_outlined,         bg: AppColors.catToys,     fg: AppColors.warning,      category: Category.toys),
    _Cat(name: 'Nursery',     icon: Icons.bed_outlined,          bg: AppColors.catNursery,  fg: AppColors.primaryDark,  category: Category.nursery),
    _Cat(name: 'Baby Gear',   icon: Icons.stroller_outlined,     bg: AppColors.catGear,     fg: AppColors.primary,      category: Category.strollers),
    _Cat(name: 'Baby Shoes',  icon: Icons.directions_walk_outlined, bg: AppColors.catClothing, fg: AppColors.primaryDark, category: Category.shoes),
  ];

  @override
  Widget build(BuildContext context) {
    final products = byCategory(_cats[_selected].category);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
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

            // Horizontal category chips
            SizedBox(
              height: 38,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                scrollDirection: Axis.horizontal,
                itemCount: _cats.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (_, i) {
                  final active = i == _selected;
                  final cat = _cats[i];
                  return GestureDetector(
                    onTap: () => setState(() => _selected = i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      padding: const EdgeInsets.symmetric(horizontal: 14),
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
                            color: active ? Colors.white : AppColors.secondaryText,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            cat.name,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: active ? Colors.white : AppColors.text,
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

            // Product list — rebuilds + scrolls to top on category change
            Expanded(
              child: products.isEmpty
                  ? const Center(
                      child: Text(
                        'No products in this category yet.',
                        style: TextStyle(color: AppColors.secondaryText),
                      ),
                    )
                  : _ProductList(
                      key: ValueKey(_selected),
                      products: products,
                      appState: widget.appState,
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

// Category definition
class _Cat {
  final String name;
  final IconData icon;
  final Color bg;
  final Color fg;
  final String category;
  const _Cat({
    required this.name,
    required this.icon,
    required this.bg,
    required this.fg,
    required this.category,
  });
}

// Product list — separate widget so ValueKey forces scroll reset on change
class _ProductList extends StatelessWidget {
  final List<Product> products;
  final AppState? appState;
  const _ProductList({super.key, required this.products, this.appState});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
      itemCount: products.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (_, i) => _ProductRow(product: products[i], appState: appState),
    );
  }
}

// Product row card — wired to AppState for cart + wishlist
class _ProductRow extends StatefulWidget {
  final Product product;
  final AppState? appState;
  const _ProductRow({required this.product, this.appState});

  @override
  State<_ProductRow> createState() => _ProductRowState();
}

class _ProductRowState extends State<_ProductRow> {
  @override
  void initState() {
    super.initState();
    widget.appState?.addListener(_rebuild);
  }

  @override
  void dispose() {
    widget.appState?.removeListener(_rebuild);
    super.dispose();
  }

  void _rebuild() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    final appState = widget.appState;
    final wishlisted = appState?.isInWishlist(p.id) ?? false;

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
              price: p.formattedPrice,
              imageUrl: p.imageUrl,
              tint: p.cardBg,
              product: p,
              appState: appState,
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
              // Product image with optional sale badge
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      width: 100,
                      height: 100,
                      color: p.cardBg,
                      child: Image.network(
                        p.imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Icon(
                          Icons.inventory_2_outlined,
                          color: p.cardBg,
                          size: 32,
                        ),
                      ),
                    ),
                  ),
                  if (p.discountPercent > 0)
                    Positioned(
                      top: 6,
                      left: 6,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.discount,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text(
                          p.discountLabel,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 8,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 14),

              // Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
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
                    const SizedBox(height: 3),
                    Text(
                      p.size,
                      style: const TextStyle(fontSize: 12, color: AppColors.secondaryText),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.star_rounded, size: 13, color: AppColors.rating),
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

                    // Price + action buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              p.formattedPrice,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: AppColors.text,
                              ),
                            ),
                            if (p.originalPrice != null)
                              Text(
                                p.formattedOriginal,
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: AppColors.hintText,
                                  decoration: TextDecoration.lineThrough,
                                ),
                              ),
                          ],
                        ),
                        Row(
                          children: [
                            // Wishlist toggle
                            GestureDetector(
                              onTap: () => appState?.toggleWishlist(p),
                              child: AnimatedSwitcher(
                                duration: const Duration(milliseconds: 200),
                                child: Icon(
                                  wishlisted
                                      ? Icons.favorite_rounded
                                      : Icons.favorite_border_rounded,
                                  key: ValueKey(wishlisted),
                                  size: 20,
                                  color: wishlisted ? AppColors.error : AppColors.hintText,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            // Add to cart
                            GestureDetector(
                              onTap: () {
                                appState?.addToCart(p);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('${p.name} added to cart'),
                                    duration: const Duration(seconds: 2),
                                    backgroundColor: AppColors.primary,
                                  ),
                                );
                              },
                              child: Container(
                                width: 32,
                                height: 32,
                                decoration: BoxDecoration(
                                  color: AppColors.primary,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Icon(Icons.add_rounded,
                                    color: Colors.white, size: 18),
                              ),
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
