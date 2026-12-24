import 'package:flutter/material.dart';
import 'package:babycare/app/theme/app_colors.dart';
import 'package:babycare/core/data/app_state.dart';
import 'package:babycare/core/data/products.dart';
import 'package:babycare/features/product/product_detail_screen.dart';

// 2-column product grid.
// Accepts an explicit [products] list so the home screen can pass
// a filtered subset when a category filter is active.
// Falls back to the bestSellers helper from core/data/products.dart when nothing is passed.

class BestSellersSection extends StatelessWidget {
  final List<Product>? products;
  final AppState? appState;

  const BestSellersSection({super.key, this.products, this.appState});

  @override
  Widget build(BuildContext context) {
    final items = products ?? bestSellers;
    return Column(
      children: [
        for (int i = 0; i < items.length; i += 2) ...[
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: _ProductCard(p: items[i], appState: appState)),
                const SizedBox(width: 12),
                Expanded(
                  child: i + 1 < items.length
                      ? _ProductCard(p: items[i + 1], appState: appState)
                      : const SizedBox(),
                ),
              ],
            ),
          ),
          if (i + 2 < items.length) const SizedBox(height: 12),
        ],
      ],
    );
  }
}

class _ProductCard extends StatelessWidget {
  final Product p;
  final AppState? appState;

  const _ProductCard({required this.p, this.appState});

  @override
  Widget build(BuildContext context) {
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  AspectRatio(
                    aspectRatio: 1.05,
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(16)),
                      child: Container(
                        color: p.cardBg,
                        child: Image.network(
                          p.imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => const Center(
                            child: Icon(Icons.inventory_2_outlined,
                                color: AppColors.border, size: 30),
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (p.discountPercent > 0)
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 7, vertical: 3),
                        decoration: BoxDecoration(
                          color: AppColors.discount,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          p.discountLabel,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      width: 28,
                      height: 28,
                      decoration: const BoxDecoration(
                          color: AppColors.surface, shape: BoxShape.circle),
                      child: const Icon(Icons.favorite_border_rounded,
                          size: 14, color: AppColors.secondaryText),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      p.brand,
                      style: const TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      p.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.text,
                      ),
                    ),
                    Text(
                      p.size,
                      style: const TextStyle(
                          fontSize: 11, color: AppColors.secondaryText),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.star_rounded,
                            size: 12, color: AppColors.rating),
                        const SizedBox(width: 3),
                        Text(
                          p.rating.toString(),
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: AppColors.secondaryText,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            p.formattedPrice,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: AppColors.text,
                            ),
                          ),
                        ),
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
                            width: 28,
                            height: 28,
                            decoration: const BoxDecoration(
                                color: AppColors.primary,
                                shape: BoxShape.circle),
                            child: const Icon(Icons.add_rounded,
                                color: AppColors.surface, size: 16),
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
