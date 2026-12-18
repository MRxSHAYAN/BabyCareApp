import 'package:flutter/material.dart';
import 'package:babycare/features/product/product_detail_screen.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  static const _items = [
    _WishItem(
      name: 'Baby Soft Lotion',
      brand: "JOHNSON'S",
      price: '\$12.00',
      imageUrl: 'https://images.pexels.com/photos/3737589/pexels-photo-3737589.jpeg?auto=compress&cs=tinysrgb&w=400',
      tint: Color(0xFFDDEEFF),
    ),
    _WishItem(
      name: 'Gentle Baby Oil',
      brand: 'MUSTELA',
      price: '\$14.00',
      imageUrl: 'https://images.pexels.com/photos/6621462/pexels-photo-6621462.jpeg?auto=compress&cs=tinysrgb&w=400',
      tint: Color(0xFFD6F4E8),
    ),
    _WishItem(
      name: 'Baby Body Powder',
      brand: 'AVEENO',
      price: '\$10.00',
      imageUrl: 'https://images.pexels.com/photos/3993449/pexels-photo-3993449.jpeg?auto=compress&cs=tinysrgb&w=400',
      tint: Color(0xFFFFF2D6),
    ),
    _WishItem(
      name: 'Tear-Free Shampoo',
      brand: 'DOVE',
      price: '\$15.00',
      imageUrl: 'https://images.pexels.com/photos/4465124/pexels-photo-4465124.jpeg?auto=compress&cs=tinysrgb&w=400',
      tint: Color(0xFFECE4FF),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 20, 20, 16),
              child: Text(
                'Wishlist',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1A1D1F),
                  letterSpacing: -0.4,
                ),
              ),
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                  childAspectRatio: 0.72,
                ),
                itemCount: _items.length,
                itemBuilder: (_, i) => GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ProductDetailScreen(
                        name: _items[i].name,
                        brand: _items[i].brand,
                        price: _items[i].price,
                        imageUrl: _items[i].imageUrl,
                        tint: _items[i].tint,
                      ),
                    ),
                  ),
                  child: _WishCard(item: _items[i]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WishItem {
  final String name;
  final String brand;
  final String price;
  final String imageUrl;
  final Color tint;
  const _WishItem({
    required this.name,
    required this.brand,
    required this.price,
    required this.imageUrl,
    required this.tint,
  });
}

class _WishCard extends StatelessWidget {
  final _WishItem item;
  const _WishCard({required this.item});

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
        children: [
          Stack(
            children: [
              Container(
                height: 140,
                decoration: BoxDecoration(
                  color: item.tint,
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(20)),
                ),
                child: ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(20)),
                  child: SizedBox(
                    width: double.infinity,
                    height: 140,
                    child: Image.network(item.imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, _) => const SizedBox()),
                  ),
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.9),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.favorite_rounded,
                      size: 15, color: Colors.redAccent),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.brand,
                    style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF568BC6),
                        letterSpacing: 0.5)),
                const SizedBox(height: 3),
                Text(item.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1A1D1F))),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(item.price,
                        style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1A1D1F))),
                    Container(
                      width: 28,
                      height: 28,
                      decoration: const BoxDecoration(
                          color: Color(0xFF568BC6), shape: BoxShape.circle),
                      child: const Icon(Icons.add_rounded,
                          color: Colors.white, size: 16),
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

