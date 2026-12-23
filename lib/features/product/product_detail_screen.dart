import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:babycare/app/theme/app_colors.dart';
import 'package:babycare/core/data/products.dart';
import 'package:babycare/core/data/app_state.dart';

class ProductDetailScreen extends StatefulWidget {
  final String name;
  final String brand;
  final String price;
  final String imageUrl;
  final Color tint;

  // Optional: when provided, the full Product object enables cart/wishlist.
  final Product? product;
  final AppState? appState;

  const ProductDetailScreen({
    super.key,
    required this.name,
    required this.brand,
    required this.price,
    required this.imageUrl,
    required this.tint,
    this.product,
    this.appState,
  });

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _sizeIndex = 0;
  int _variantIndex = 0;
  int _qty = 1;

  final sizes    = ['100 ml', '200 ml', '300 ml'];
  final variants = ['Regular', 'Sensitive', 'Organic'];

  bool get _wishlisted {
    if (widget.appState == null || widget.product == null) return false;
    return widget.appState!.isInWishlist(widget.product!.id);
  }

  void _toggleWishlist() {
    if (widget.appState != null && widget.product != null) {
      widget.appState!.toggleWishlist(widget.product!);
      setState(() {}); // refresh icon
    } else {
      setState(() {});
    }
  }

  void _addToCart() {
    if (widget.appState != null && widget.product != null) {
      widget.appState!.addToCart(widget.product!, qty: _qty);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${widget.name} added to cart'),
          duration: const Duration(seconds: 2),
          backgroundColor: AppColors.primary,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: Column(
          children: [
            // ── Scrollable content ─────────────────
            Expanded(
              child: CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  // Product image as a collapsible sliver header
                  SliverAppBar(
                    expandedHeight: 320,
                    pinned: true,
                    backgroundColor: widget.tint,
                    elevation: 0,
                    leading: Padding(
                      padding: const EdgeInsets.only(left: 12),
                      child: _CircleBtn(
                        icon: Icons.arrow_back_rounded,
                        onTap: () => Navigator.pop(context),
                      ),
                    ),
                    actions: [
                      Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: _CircleBtn(
                          icon: _wishlisted
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          iconColor: _wishlisted
                              ? AppColors.error
                              : AppColors.text,
                          onTap: _toggleWishlist,
                        ),
                      ),
                    ],
                    flexibleSpace: FlexibleSpaceBar(
                      collapseMode: CollapseMode.pin,
                      background: Container(
                        color: widget.tint,
                        child: Image.network(
                          widget.imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Center(
                            child: Icon(
                              Icons.inventory_2_outlined,
                              size: 80,
                              color: widget.tint.withValues(alpha: 0.4),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  // All the product information below the image
                  SliverToBoxAdapter(
                    child: Container(
                      decoration: const BoxDecoration(
                        color: AppColors.background,
                        borderRadius:
                            BorderRadius.vertical(top: Radius.circular(24)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 20),

                          // ── Brand + rating ─────────────────
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 20),
                            child: Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                // Brand chip
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 5),
                                  decoration: BoxDecoration(
                                    color: AppColors.primaryLight,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    widget.brand,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                ),

                                // Stars + count
                                Row(
                                  children: [
                                    ...List.generate(
                                      5,
                                      (_) => const Icon(Icons.star_rounded,
                                          size: 15, color: AppColors.rating),
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      widget.product != null
                                          ? '${widget.product!.rating}  (${widget.product!.reviewCount} reviews)'
                                          : '4.8  (240 reviews)',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: AppColors.secondaryText,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 12),

                          // ── Name + price ───────────────────
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 20),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Text(
                                    widget.name,
                                    style: const TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.text,
                                      letterSpacing: -0.4,
                                      height: 1.2,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  widget.price,
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 20),
                          const _Divider(),
                          const SizedBox(height: 20),

                          // ── Size ───────────────────────────
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20),
                            child: Text(
                              'Size',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: AppColors.text,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 20),
                            child: Wrap(
                              spacing: 10,
                              runSpacing: 8,
                              children: List.generate(sizes.length, (i) {
                                final active = i == _sizeIndex;
                                return GestureDetector(
                                  onTap: () =>
                                      setState(() => _sizeIndex = i),
                                  child: AnimatedContainer(
                                    duration:
                                        const Duration(milliseconds: 150),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 20, vertical: 10),
                                    decoration: BoxDecoration(
                                      color: active
                                          ? AppColors.primary
                                          : AppColors.surface,
                                      borderRadius:
                                          BorderRadius.circular(10),
                                      border: Border.all(
                                        color: active
                                            ? AppColors.primary
                                            : AppColors.border,
                                      ),
                                    ),
                                    child: Text(
                                      sizes[i],
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: active
                                            ? AppColors.surface
                                            : AppColors.text,
                                      ),
                                    ),
                                  ),
                                );
                              }),
                            ),
                          ),

                          const SizedBox(height: 20),

                          // ── Variant ────────────────────────
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20),
                            child: Text(
                              'Variant',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: AppColors.text,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 20),
                            child: Wrap(
                              spacing: 10,
                              runSpacing: 8,
                              children:
                                  List.generate(variants.length, (i) {
                                final active = i == _variantIndex;
                                return GestureDetector(
                                  onTap: () =>
                                      setState(() => _variantIndex = i),
                                  child: AnimatedContainer(
                                    duration:
                                        const Duration(milliseconds: 150),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 20, vertical: 10),
                                    decoration: BoxDecoration(
                                      color: active
                                          ? AppColors.primary
                                          : AppColors.surface,
                                      borderRadius:
                                          BorderRadius.circular(10),
                                      border: Border.all(
                                        color: active
                                            ? AppColors.primary
                                            : AppColors.border,
                                      ),
                                    ),
                                    child: Text(
                                      variants[i],
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: active
                                            ? AppColors.surface
                                            : AppColors.text,
                                      ),
                                    ),
                                  ),
                                );
                              }),
                            ),
                          ),

                          const SizedBox(height: 20),
                          const _Divider(),
                          const SizedBox(height: 20),

                          // ── Description ────────────────────
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20),
                            child: Text(
                              'About this product',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: AppColors.text,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 20),
                            child: Text(
                              widget.product?.description.isNotEmpty == true
                                  ? widget.product!.description
                                  : 'Gentle and nourishing formula designed to keep delicate skin soft, smooth, and hydrated all day. Enriched with natural ingredients and free from harmful chemicals. Pediatrician tested and approved for daily use on newborns and infants.',
                              style: const TextStyle(
                                fontSize: 14,
                                color: AppColors.secondaryText,
                                height: 1.7,
                              ),
                            ),
                          ),

                          const SizedBox(height: 20),
                          const _Divider(),
                          const SizedBox(height: 20),

                          // ── Highlights ─────────────────────
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 20),
                            child: const Wrap(
                              spacing: 10,
                              runSpacing: 10,
                              children: [
                                _Highlight(
                                    icon: Icons.verified_outlined,
                                    label: 'Pediatrician approved'),
                                _Highlight(
                                    icon: Icons.eco_outlined,
                                    label: 'Natural ingredients'),
                                _Highlight(
                                    icon: Icons.local_shipping_outlined,
                                    label: 'Free delivery'),
                                _Highlight(
                                    icon: Icons.autorenew_rounded,
                                    label: 'Easy returns'),
                              ],
                            ),
                          ),

                          const SizedBox(height: 32),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ── Pinned bottom action bar ───────────
            Container(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
              decoration: const BoxDecoration(
                color: AppColors.surface,
                border: Border(top: BorderSide(color: AppColors.border)),
              ),
              child: SafeArea(
                top: false,
                child: Row(
                  children: [
                    // Quantity selector
                    Container(
                      height: 50,
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _QtyBtn(
                            icon: Icons.remove,
                            onTap: () {
                              if (_qty > 1) setState(() => _qty--);
                            },
                          ),
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 16),
                            child: Text(
                              '$_qty',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: AppColors.text,
                              ),
                            ),
                          ),
                          _QtyBtn(
                            icon: Icons.add,
                            onTap: () => setState(() => _qty++),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 14),

                    // Add to cart button
                    Expanded(
                      child: SizedBox(
                        height: 50,
                        child: ElevatedButton.icon(
                          onPressed: _addToCart,
                          icon: const Icon(Icons.shopping_bag_outlined,
                              size: 18),
                          label: const Text(
                            'Add to Cart',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: AppColors.surface,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Small reusable widgets ────────────────────────────────────────────────────

class _CircleBtn extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;
  const _CircleBtn({
    required this.icon,
    required this.onTap,
    this.iconColor = AppColors.text,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: AppColors.surface.withValues(alpha: 0.92),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 18, color: iconColor),
      ),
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
      child: SizedBox(
        width: 46,
        height: 50,
        child: Icon(icon, size: 16, color: AppColors.text),
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) {
    return const Divider(
      height: 1,
      indent: 20,
      endIndent: 20,
      color: AppColors.border,
    );
  }
}

class _Highlight extends StatelessWidget {
  final IconData icon;
  final String label;
  const _Highlight({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: AppColors.primary),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppColors.text,
            ),
          ),
        ],
      ),
    );
  }
}
