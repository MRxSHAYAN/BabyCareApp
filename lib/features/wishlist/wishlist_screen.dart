import 'package:flutter/material.dart';
import 'package:babycare/app/theme/app_colors.dart';
import 'package:babycare/features/product/product_detail_screen.dart';

class _WishItem {
  final String name;
  final String brand;
  final String size;
  final String price;
  final double rating;
  final String imageUrl;
  final Color bg;
  const _WishItem({
    required this.name,
    required this.brand,
    required this.size,
    required this.price,
    required this.rating,
    required this.imageUrl,
    required this.bg,
  });
}

const _items = [
  _WishItem(
    name: 'Baby Soft Lotion',
    brand: "JOHNSON'S",
    size: '200 ml',
    price: 'PKR 1,200',
    rating: 4.8,
    imageUrl:
        'https://images.pexels.com/photos/3737589/pexels-photo-3737589.jpeg'
        '?auto=compress&cs=tinysrgb&w=400',
    bg: AppColors.catClothing,
  ),
  _WishItem(
    name: 'Gentle Baby Oil',
    brand: 'MUSTELA',
    size: '150 ml',
    price: 'PKR 1,400',
    rating: 4.6,
    imageUrl:
        'https://images.pexels.com/photos/6621462/pexels-photo-6621462.jpeg'
        '?auto=compress&cs=tinysrgb&w=400',
    bg: AppColors.catToys,
  ),
  _WishItem(
    name: 'Baby Body Powder',
    brand: 'AVEENO',
    size: '150 g',
    price: 'PKR 980',
    rating: 4.5,
    imageUrl:
        'https://images.pexels.com/photos/3993449/pexels-photo-3993449.jpeg'
        '?auto=compress&cs=tinysrgb&w=400',
    bg: AppColors.catCare,
  ),
  _WishItem(
    name: 'Tear-Free Shampoo',
    brand: 'DOVE',
    size: '250 ml',
    price: 'PKR 1,500',
    rating: 4.7,
    imageUrl:
        'https://images.pexels.com/photos/4465124/pexels-photo-4465124.jpeg'
        '?auto=compress&cs=tinysrgb&w=400',
    bg: AppColors.catNursery,
  ),
];

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 4),
              child: Row(
                children: [
                  const Text(
                    'Wishlist',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: AppColors.text,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${_items.length}',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                itemCount: _items.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (_, i) => _WishCard(item: _items[i]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WishCard extends StatefulWidget {
  final _WishItem item;
  const _WishCard({required this.item});

  @override
  State<_WishCard> createState() => _WishCardState();
}

class _WishCardState extends State<_WishCard> {
  bool _inCart = false;

  @override
  Widget build(BuildContext context) {
    final item = widget.item;

    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProductDetailScreen(
              name: item.name,
              brand: item.brand,
              price: item.price,
              imageUrl: item.imageUrl,
              tint: item.bg,
            ),
          ),
        ),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Product image
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  width: 90,
                  height: 90,
                  color: item.bg,
                  child: Image.network(
                    item.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Icon(
                      Icons.inventory_2_outlined,
                      color: item.bg,
                      size: 28,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),

              // Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.brand,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      item.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.text,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      item.size,
                      style: const TextStyle(
                          fontSize: 12, color: AppColors.secondaryText),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.star_rounded,
                            size: 13, color: AppColors.rating),
                        const SizedBox(width: 3),
                        Text(
                          item.rating.toString(),
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.text,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          item.price,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: AppColors.text,
                          ),
                        ),
                        // Toggle add-to-cart with animation
                        GestureDetector(
                          onTap: () =>
                              setState(() => _inCart = !_inCart),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 7),
                            decoration: BoxDecoration(
                              color: _inCart
                                  ? AppColors.success
                                  : AppColors.primary,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  _inCart
                                      ? Icons.check_rounded
                                      : Icons.add_shopping_cart_rounded,
                                  color: Colors.white,
                                  size: 14,
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  _inCart ? 'Added' : 'Add to Cart',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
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
