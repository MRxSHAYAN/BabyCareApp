import 'package:flutter/material.dart';

class ProductDetailScreen extends StatefulWidget {
  final String name;
  final String brand;
  final String price;
  final String imageUrl;
  final Color tint;

  const ProductDetailScreen({
    super.key,
    required this.name,
    required this.brand,
    required this.price,
    required this.imageUrl,
    required this.tint,
  });

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _size = 0;
  int _variant = 0;
  int _qty = 1;
  bool _wishlisted = false;

  final sizes = ['100 ml', '200 ml', '300 ml'];
  final variants = ['Regular', 'Sensitive', 'Organic'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // ── Image hero ───────────────────────────
          Stack(
            children: [
              Container(
                height: 340,
                width: double.infinity,
                color: widget.tint,
                child: Image.network(
                  widget.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, _) => Center(
                    child: Icon(Icons.inventory_2_outlined,
                        size: 80, color: widget.tint),
                  ),
                ),
              ),
              // Gradient fade at bottom
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                height: 100,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        Colors.white,
                        Colors.white.withValues(alpha: 0),
                      ],
                    ),
                  ),
                ),
              ),
              // Back
              Positioned(
                top: 52,
                left: 20,
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: _FloatBtn(icon: Icons.arrow_back_rounded),
                ),
              ),
              // Wishlist
              Positioned(
                top: 52,
                right: 20,
                child: GestureDetector(
                  onTap: () => setState(() => _wishlisted = !_wishlisted),
                  child: _FloatBtn(
                    icon: _wishlisted
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    iconColor: _wishlisted
                        ? Colors.redAccent
                        : const Color(0xFF8A929E),
                  ),
                ),
              ),
            ],
          ),

          // ── Info ─────────────────────────────────
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: Color(0xFFF4F6FA),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Brand + stars
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE6F0FB),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(widget.brand,
                              style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF568BC6))),
                        ),
                        Row(
                          children: [
                            ...List.generate(5, (i) => const Icon(
                                Icons.star_rounded,
                                size: 15,
                                color: Color(0xFFFFC107))),
                            const SizedBox(width: 6),
                            const Text('4.8 (240)',
                                style: TextStyle(
                                    fontSize: 12,
                                    color: Color(0xFF8A929E))),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    // Name + price
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(widget.name,
                              style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF1A1D1F),
                                  letterSpacing: -0.5)),
                        ),
                        const SizedBox(width: 10),
                        Text(widget.price,
                            style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF568BC6))),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Size
                    const Text('Size',
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1A1D1F))),
                    const SizedBox(height: 10),
                    Row(
                      children: List.generate(sizes.length, (i) {
                        final active = i == _size;
                        return GestureDetector(
                          onTap: () => setState(() => _size = i),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 150),
                            margin: const EdgeInsets.only(right: 10),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 11),
                            decoration: BoxDecoration(
                              color: active
                                  ? const Color(0xFF568BC6)
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: active
                                  ? [
                                      BoxShadow(
                                        color: const Color(0xFF568BC6)
                                            .withValues(alpha: 0.3),
                                        blurRadius: 8,
                                        offset: const Offset(0, 4),
                                      )
                                    ]
                                  : [],
                            ),
                            child: Text(sizes[i],
                                style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: active
                                        ? Colors.white
                                        : const Color(0xFF1A1D1F))),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 20),

                    // Variant
                    const Text('Variant',
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1A1D1F))),
                    const SizedBox(height: 10),
                    Row(
                      children: List.generate(variants.length, (i) {
                        final active = i == _variant;
                        return GestureDetector(
                          onTap: () => setState(() => _variant = i),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 150),
                            margin: const EdgeInsets.only(right: 10),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 11),
                            decoration: BoxDecoration(
                              color: active
                                  ? const Color(0xFF568BC6)
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: active
                                  ? [
                                      BoxShadow(
                                        color: const Color(0xFF568BC6)
                                            .withValues(alpha: 0.3),
                                        blurRadius: 8,
                                        offset: const Offset(0, 4),
                                      )
                                    ]
                                  : [],
                            ),
                            child: Text(variants[i],
                                style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: active
                                        ? Colors.white
                                        : const Color(0xFF1A1D1F))),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 20),

                    // Description
                    const Text('Description',
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1A1D1F))),
                    const SizedBox(height: 8),
                    const Text(
                      'Gentle and nourishing formula designed to keep delicate skin soft, smooth, and hydrated all day. Enriched with natural ingredients and free from harmful chemicals. Pediatrician tested and approved for daily use.',
                      style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF8A929E),
                          height: 1.65),
                    ),
                    const SizedBox(height: 24),

                    // Qty + Add to cart
                    Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.05),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              _QtyBtn(
                                icon: Icons.remove,
                                onTap: () {
                                  if (_qty > 1) setState(() => _qty--);
                                },
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 14),
                                child: Text('$_qty',
                                    style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFF1A1D1F))),
                              ),
                              _QtyBtn(
                                icon: Icons.add,
                                onTap: () => setState(() => _qty++),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: SizedBox(
                            height: 54,
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF568BC6),
                                foregroundColor: Colors.white,
                                elevation: 0,
                                shadowColor: const Color(0xFF568BC6)
                                    .withValues(alpha: 0.4),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16)),
                              ),
                              child: const Text('Add to Cart',
                                  style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700)),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FloatBtn extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  const _FloatBtn({
    required this.icon,
    this.iconColor = const Color(0xFF1A1D1F),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Icon(icon, size: 20, color: iconColor),
    );
  }
}

class _QtyBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _QtyBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 46,
        height: 46,
        alignment: Alignment.center,
        child: Icon(icon, size: 18, color: const Color(0xFF1A1D1F)),
      ),
    );
  }
}

