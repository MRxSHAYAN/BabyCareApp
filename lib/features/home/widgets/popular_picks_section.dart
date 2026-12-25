import 'package:flutter/material.dart';
import 'package:babycare/app/theme/app_colors.dart';
import 'package:babycare/core/data/app_state.dart';
import 'package:babycare/core/data/products.dart';
import 'package:babycare/features/product/product_detail_screen.dart';

class PopularPicksSection extends StatelessWidget {
  final List<Product>? products;
  final AppState? appState;
  const PopularPicksSection({super.key, this.products, this.appState});

  @override
  Widget build(BuildContext context) {
    final items = products ?? popularPicks;
    return SizedBox(
      height: 230,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (_, i) => _PickCard(p: items[i], appState: appState),
      ),
    );
  }
}

// StatefulWidget so heart reflects live wishlist state.
class _PickCard extends StatefulWidget {
  final Product p;
  final AppState? appState;
  const _PickCard({required this.p, this.appState});

  @override
  State<_PickCard> createState() => _PickCardState();
}

class _PickCardState extends State<_PickCard> {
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
    final p = widget.p;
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
          width: 148,
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                    child: Container(
                      height: 116, width: double.infinity,
                      color: p.cardBg,
                      child: Image.network(
                        p.imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => const Center(
                          child: Icon(Icons.inventory_2_outlined, color: AppColors.border, size: 28),
                        ),
                      ),
                    ),
                  ),
                  // Live heart
                  Positioned(
                    top: 6, right: 6,
                    child: GestureDetector(
                      onTap: () => appState?.toggleWishlist(p),
                      child: Container(
                        width: 26, height: 26,
                        decoration: BoxDecoration(
                          color: wishlisted ? AppColors.errorLight : AppColors.surface,
                          shape: BoxShape.circle,
                          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 4)],
                        ),
                        child: Icon(
                          wishlisted ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                          size: 13,
                          color: wishlisted ? AppColors.error : AppColors.secondaryText,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(p.brand, style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w700, color: AppColors.primary, letterSpacing: 0.5)),
                    const SizedBox(height: 2),
                    Text(p.name, maxLines: 1, overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.text)),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.star_rounded, size: 11, color: AppColors.rating),
                        const SizedBox(width: 3),
                        Text(p.rating.toString(),
                            style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.secondaryText)),
                        const SizedBox(width: 6),
                        Expanded(child: Text(p.size, overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 10, color: AppColors.hintText))),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(child: Text(p.formattedPrice, overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.text))),
                        GestureDetector(
                          onTap: () {
                            appState?.addToCart(p);
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                              content: Text('${p.name} added to cart'),
                              duration: const Duration(seconds: 2),
                              backgroundColor: AppColors.primary,
                            ));
                          },
                          child: Container(
                            width: 26, height: 26,
                            decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                            child: const Icon(Icons.add_rounded, color: Colors.white, size: 14),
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
