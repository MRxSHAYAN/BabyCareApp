import 'package:flutter/material.dart';
import 'package:babycare/app/theme/app_colors.dart';
import 'package:babycare/features/product/product_detail_screen.dart';

class _Pick {
  final String brand;
  final String name;
  final String size;
  final String price;
  final double rating;
  final String imageUrl;
  final Color bg;
  const _Pick({
    required this.brand,
    required this.name,
    required this.size,
    required this.price,
    required this.rating,
    required this.imageUrl,
    required this.bg,
  });
}

const _picks = [
  _Pick(
    brand: 'MUSTELA',
    name: 'Gentle Baby Oil',
    size: '150 ml',
    price: 'PKR 1,400',
    rating: 4.6,
    imageUrl:
        'https://images.pexels.com/photos/6621462/pexels-photo-6621462.jpeg'
        '?auto=compress&cs=tinysrgb&w=400',
    bg: AppColors.catToys,
  ),
  _Pick(
    brand: 'AVEENO',
    name: 'Baby Wash & Shampoo',
    size: '354 ml',
    price: 'PKR 1,650',
    rating: 4.9,
    imageUrl:
        'https://images.pexels.com/photos/4465124/pexels-photo-4465124.jpeg'
        '?auto=compress&cs=tinysrgb&w=400',
    bg: AppColors.catNursery,
  ),
  _Pick(
    brand: 'PAMPERS',
    name: 'Sensitive Wipes',
    size: '56 sheets',
    price: 'PKR 680',
    rating: 4.7,
    imageUrl:
        'https://images.pexels.com/photos/5938567/pexels-photo-5938567.jpeg'
        '?auto=compress&cs=tinysrgb&w=400',
    bg: AppColors.catFeeding,
  ),
  _Pick(
    brand: "JOHNSON'S",
    name: 'Bedtime Lotion',
    size: '300 ml',
    price: 'PKR 1,100',
    rating: 4.8,
    imageUrl:
        'https://images.pexels.com/photos/3737589/pexels-photo-3737589.jpeg'
        '?auto=compress&cs=tinysrgb&w=400',
    bg: AppColors.catClothing,
  ),
];

/// Horizontal scrolling picks list.
/// The section title is rendered by the parent (HomeScreen).
class PopularPicksSection extends StatelessWidget {
  const PopularPicksSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 210,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _picks.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (_, i) {
          final p = _picks[i];
          return _PickCard(
            p: p,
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
          );
        },
      ),
    );
  }
}

class _PickCard extends StatelessWidget {
  final _Pick p;
  final VoidCallback onTap;
  const _PickCard({required this.p, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          width: 148,
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(16)),
                child: Container(
                  height: 116,
                  width: double.infinity,
                  color: p.bg,
                  child: Image.network(
                    p.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const Center(
                      child: Icon(Icons.inventory_2_outlined,
                          color: AppColors.border, size: 28),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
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
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.text,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.star_rounded,
                            size: 11, color: AppColors.rating),
                        const SizedBox(width: 3),
                        Text(
                          p.rating.toString(),
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: AppColors.secondaryText,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            p.size,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 10,
                              color: AppColors.hintText,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      p.price,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.text,
                      ),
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
