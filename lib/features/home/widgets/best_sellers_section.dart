import 'package:flutter/material.dart';
import 'package:babycare/app/theme/app_colors.dart';
import 'package:babycare/features/product/product_detail_screen.dart';

class _Product {
  final String brand;
  final String name;
  final String qty;
  final String price;
  final String? discount;
  final double rating;
  final String imageUrl;
  final Color bg;

  const _Product({
    required this.brand,
    required this.name,
    required this.qty,
    required this.price,
    this.discount,
    required this.rating,
    required this.imageUrl,
    required this.bg,
  });
}

const _products = [
  _Product(
    brand: "JOHNSON'S",
    name: 'Baby Soft Lotion',
    qty: '200 ml',
    price: 'PKR 1,200',
    discount: '10%',
    rating: 4.8,
    imageUrl:
        'https://images.pexels.com/photos/3737589/pexels-photo-3737589.jpeg'
        '?auto=compress&cs=tinysrgb&w=400',
    bg: AppColors.catClothing,
  ),
  _Product(
    brand: 'PAMPERS',
    name: 'Baby Diapers',
    qty: '36 pcs',
    price: 'PKR 1,850',
    rating: 4.9,
    imageUrl:
        'https://images.pexels.com/photos/3662667/pexels-photo-3662667.jpeg'
        '?auto=compress&cs=tinysrgb&w=400',
    bg: AppColors.catFeeding,
  ),
  _Product(
    brand: 'DOVE',
    name: 'Tear-Free Shampoo',
    qty: '250 ml',
    price: 'PKR 1,500',
    discount: '15%',
    rating: 4.7,
    imageUrl:
        'https://images.pexels.com/photos/4465124/pexels-photo-4465124.jpeg'
        '?auto=compress&cs=tinysrgb&w=400',
    bg: AppColors.catNursery,
  ),
  _Product(
    brand: 'MUSTELA',
    name: 'Gentle Baby Oil',
    qty: '150 ml',
    price: 'PKR 1,400',
    rating: 4.6,
    imageUrl:
        'https://images.pexels.com/photos/6621462/pexels-photo-6621462.jpeg'
        '?auto=compress&cs=tinysrgb&w=400',
    bg: AppColors.catToys,
  ),
  _Product(
    brand: 'AVEENO',
    name: 'Baby Body Powder',
    qty: '150 g',
    price: 'PKR 980',
    rating: 4.5,
    imageUrl:
        'https://images.pexels.com/photos/3993449/pexels-photo-3993449.jpeg'
        '?auto=compress&cs=tinysrgb&w=400',
    bg: AppColors.catCare,
  ),
  _Product(
    brand: 'HUGGIES',
    name: 'Baby Wet Wipes',
    qty: '80 sheets',
    price: 'PKR 750',
    discount: '10%',
    rating: 4.8,
    imageUrl:
        'https://images.pexels.com/photos/5938567/pexels-photo-5938567.jpeg'
        '?auto=compress&cs=tinysrgb&w=400',
    bg: AppColors.catGear,
  ),
];

/// 2-column product grid.
/// The section title is rendered by the parent (HomeScreen).
class BestSellersSection extends StatelessWidget {
  const BestSellersSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (int i = 0; i < _products.length; i += 2) ...[
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: _ProductCard(p: _products[i])),
                const SizedBox(width: 12),
                Expanded(
                  child: i + 1 < _products.length
                      ? _ProductCard(p: _products[i + 1])
                      : const SizedBox(),
                ),
              ],
            ),
          ),
          if (i + 2 < _products.length) const SizedBox(height: 12),
        ],
      ],
    );
  }
}

class _ProductCard extends StatelessWidget {
  final _Product p;
  const _ProductCard({required this.p});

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
                        color: p.bg,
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
                  if (p.discount != null)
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
                          '${p.discount} OFF',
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
                      p.qty,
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
                            p.price,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: AppColors.text,
                            ),
                          ),
                        ),
                        Container(
                          width: 28,
                          height: 28,
                          decoration: const BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle),
                          child: const Icon(Icons.add_rounded,
                              color: AppColors.surface, size: 16),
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
