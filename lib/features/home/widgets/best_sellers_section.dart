import 'package:flutter/material.dart';

class BestSellersSection extends StatelessWidget {
  const BestSellersSection({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, Object>> products = [
      {
        'brand': 'BABY CARE',
        'title': 'Soft Baby Lotion',
        'price': '200 ml ~ \$12',
        'bgColor': const Color(0xFF4CA5E8),
        'image': 'https://images.unsplash.com/photo-1515488042361-ee00e0ddd4e4?w=400',
      },
      {
        'brand': 'GENTLE WASH',
        'title': 'Tear-Free Shampoo',
        'price': '250 ml ~ \$15',
        'bgColor': const Color(0xFF2874C5),
        'image': 'https://images.unsplash.com/photo-1596462502278-27bfdc403348?w=400',
      },
      {
        'brand': 'PURE SKIN',
        'title': 'Organic Baby Powder',
        'price': '150 g ~ \$10',
        'bgColor': const Color(0xFF2CB1A6),
        'image': 'https://images.unsplash.com/photo-1620916566398-39f1143ab7be?w=400',
      },
      {
        'brand': 'DAILY CARE',
        'title': 'Soothing Baby Oil',
        'price': '200 ml ~ \$14',
        'bgColor': const Color(0xFF6B5CE7),
        'image': 'https://images.unsplash.com/photo-1608248597279-f99d160bfcbc?w=400',
      },
    ];

    return Column(
      children: [
        // Section Header: "Best Sellers" + "See all"
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Best Sellers',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1A1D1F),
              ),
            ),
            TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: const Text(
                'See all',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF8A929E),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),

        // 2-Column Product Grid
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: products.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: 0.78,
          ),
          itemBuilder: (context, index) {
            final item = products[index];
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Top Colored Product Card Area
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.all(6),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: item['bgColor'] as Color,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item['brand'] as String,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.8),
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.5,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            item['title'] as String,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Expanded(
                            child: Center(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.network(
                                  item['image'] as String,
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                  errorBuilder: (context, error, stackTrace) {
                                    return const Icon(
                                      Icons.inventory_2_outlined,
                                      color: Colors.white,
                                      size: 32,
                                    );
                                  },
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Bottom White Price Footer
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Text(
                      item['price'] as String,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1A1D1F),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}