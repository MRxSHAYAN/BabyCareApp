import 'package:flutter/material.dart';

class _Product {
  final String brand;
  final String name;
  final String qty;
  final String price;
  final String imageUrl;
  final Color tint;

  const _Product({
    required this.brand,
    required this.name,
    required this.qty,
    required this.price,
    required this.imageUrl,
    required this.tint,
  });
}

const _products = [
  _Product(
    brand: "JOHNSON'S",
    name: 'Baby Soft Lotion',
    qty: '200 ml',
    price: '\$12.00',
    imageUrl:
        'https://images.pexels.com/photos/3737589/pexels-photo-3737589.jpeg'
        '?auto=compress&cs=tinysrgb&w=400',
    tint: Color(0xFFDDEEFF),
  ),
  _Product(
    brand: 'PAMPERS',
    name: 'Baby Diapers',
    qty: '36 pcs',
    price: '\$18.50',
    imageUrl:
        'https://images.pexels.com/photos/3662667/pexels-photo-3662667.jpeg'
        '?auto=compress&cs=tinysrgb&w=400',
    tint: Color(0xFFDDF0FF),
  ),
  _Product(
    brand: 'DOVE',
    name: 'Tear-Free Shampoo',
    qty: '250 ml',
    price: '\$15.00',
    imageUrl:
        'https://images.pexels.com/photos/4465124/pexels-photo-4465124.jpeg'
        '?auto=compress&cs=tinysrgb&w=400',
    tint: Color(0xFFECE4FF),
  ),
  _Product(
    brand: 'MUSTELA',
    name: 'Gentle Baby Oil',
    qty: '150 ml',
    price: '\$14.00',
    imageUrl:
        'https://images.pexels.com/photos/6621462/pexels-photo-6621462.jpeg'
        '?auto=compress&cs=tinysrgb&w=400',
    tint: Color(0xFFD6F4E8),
  ),
  _Product(
    brand: 'AVEENO',
    name: 'Baby Body Powder',
    qty: '150 g',
    price: '\$10.00',
    imageUrl:
        'https://images.pexels.com/photos/3993449/pexels-photo-3993449.jpeg'
        '?auto=compress&cs=tinysrgb&w=400',
    tint: Color(0xFFFFF2D6),
  ),
  _Product(
    brand: 'HUGGIES',
    name: 'Baby Wet Wipes',
    qty: '80 sheets',
    price: '\$8.00',
    imageUrl:
        'https://images.pexels.com/photos/5938567/pexels-photo-5938567.jpeg'
        '?auto=compress&cs=tinysrgb&w=400',
    tint: Color(0xFFFFE0E0),
  ),
];

class BestSellersSection extends StatelessWidget {
  const BestSellersSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Best Sellers',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1A1D1F),
                letterSpacing: -0.4,
              ),
            ),
            GestureDetector(
              onTap: () {},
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
        const SizedBox(height: 16),

        for (int i = 0; i < _products.length; i += 2) ...[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _Card(p: _products[i])),
              const SizedBox(width: 14),
              Expanded(
                child: i + 1 < _products.length
                    ? _Card(p: _products[i + 1])
                    : const SizedBox(),
              ),
            ],
          ),
          if (i + 2 < _products.length) const SizedBox(height: 14),
        ],
      ],
    );
  }
}

class _Card extends StatelessWidget {
  final _Product p;
  const _Card({required this.p});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // ── Image ───────────────────────────────────
          Stack(
            children: [
              Container(
                height: 140,
                decoration: BoxDecoration(
                  color: p.tint,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),
                ),
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    height: 140,
                    child: Image.network(
                      p.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Center(
                        child: Icon(
                          Icons.image_not_supported_outlined,
                          color: p.tint.withValues(alpha: 0.6),
                          size: 30,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // Heart
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.90),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.06),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.favorite_border_rounded,
                    size: 15,
                    color: Color(0xFF8A929E),
                  ),
                ),
              ),
            ],
          ),

          // ── Info ────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Brand
                Text(
                  p.brand,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF568BC6),
                    letterSpacing: 0.6,
                  ),
                ),
                const SizedBox(height: 3),

                // Name
                Text(
                  p.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A1D1F),
                  ),
                ),
                const SizedBox(height: 2),

                // Qty
                Text(
                  p.qty,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF8A929E),
                  ),
                ),
                const SizedBox(height: 10),

                // Price + add button
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      p.price,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1A1D1F),
                      ),
                    ),
                    Container(
                      width: 30,
                      height: 30,
                      decoration: const BoxDecoration(
                        color: Color(0xFF568BC6),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.add_rounded,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
