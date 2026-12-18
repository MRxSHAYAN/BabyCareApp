import 'package:flutter/material.dart';
import 'package:babycare/app/theme/app_colors.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final List<_Item> items = [
    _Item(
      name: 'Baby Soft Lotion',
      brand: "JOHNSON'S",
      price: 1200.0,
      qty: 2,
      imageUrl:
          'https://images.pexels.com/photos/3737589/pexels-photo-3737589.jpeg'
          '?auto=compress&cs=tinysrgb&w=200',
      bg: AppColors.catClothing,
    ),
    _Item(
      name: 'Tear-Free Shampoo',
      brand: 'DOVE',
      price: 1500.0,
      qty: 1,
      imageUrl:
          'https://images.pexels.com/photos/4465124/pexels-photo-4465124.jpeg'
          '?auto=compress&cs=tinysrgb&w=200',
      bg: AppColors.catNursery,
    ),
    _Item(
      name: 'Gentle Baby Oil',
      brand: 'MUSTELA',
      price: 1400.0,
      qty: 1,
      imageUrl:
          'https://images.pexels.com/photos/6621462/pexels-photo-6621462.jpeg'
          '?auto=compress&cs=tinysrgb&w=200',
      bg: AppColors.catToys,
    ),
  ];

  double get _total => items.fold(0, (s, i) => s + i.price * i.qty);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 14),
              child: Row(
                children: [
                  const Text('My Cart',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: AppColors.text,
                        letterSpacing: -0.4,
                      )),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text('${items.length} items',
                        style: const TextStyle(
                          color: AppColors.primary,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        )),
                  ),
                ],
              ),
            ),

            Expanded(
              child: items.isEmpty
                  ? const Center(
                      child: Text('Your cart is empty',
                          style: TextStyle(
                              color: AppColors.secondaryText,
                              fontSize: 15)))
                  : ListView.separated(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: items.length,
                      separatorBuilder: (_, __) =>
                          const SizedBox(height: 10),
                      itemBuilder: (_, i) => _CartCard(
                        item: items[i],
                        onRemove: () =>
                            setState(() => items.removeAt(i)),
                        onIncrease: () =>
                            setState(() => items[i].qty++),
                        onDecrease: () {
                          if (items[i].qty > 1) {
                            setState(() => items[i].qty--);
                          }
                        },
                      ),
                    ),
            ),

            // Summary + checkout
            Container(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
              decoration: const BoxDecoration(
                color: AppColors.surface,
                border: Border(top: BorderSide(color: AppColors.border)),
              ),
              child: Column(
                children: [
                  _SummaryRow(
                      label: 'Subtotal',
                      value: 'PKR ${_total.toStringAsFixed(0)}'),
                  const SizedBox(height: 8),
                  const _SummaryRow(
                      label: 'Delivery',
                      value: 'Free',
                      valueColor: AppColors.success),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 14),
                    child: Divider(color: AppColors.divider, height: 1),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Total',
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: AppColors.text)),
                      Text('PKR ${_total.toStringAsFixed(0)}',
                          style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primary)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: AppColors.surface,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                      ),
                      child: const Text('Proceed to Checkout',
                          style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Data + sub-widgets ────────────────────────────────────────────────────────

class _Item {
  final String name;
  final String brand;
  final double price;
  int qty;
  final String imageUrl;
  final Color bg;
  _Item({
    required this.name,
    required this.brand,
    required this.price,
    required this.qty,
    required this.imageUrl,
    required this.bg,
  });
}

class _CartCard extends StatelessWidget {
  final _Item item;
  final VoidCallback onRemove;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;
  const _CartCard({
    required this.item,
    required this.onRemove,
    required this.onIncrease,
    required this.onDecrease,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          // Product image
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Container(
              width: 68,
              height: 68,
              color: item.bg,
              child: Image.network(
                item.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const Icon(
                    Icons.inventory_2_outlined,
                    color: AppColors.border,
                    size: 26),
              ),
            ),
          ),
          const SizedBox(width: 12),

          // Name + qty controls
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.brand,
                    style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                        letterSpacing: 0.4)),
                const SizedBox(height: 2),
                Text(item.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.text)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _QtyBtn(icon: Icons.remove, onTap: onDecrease),
                    Padding(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 10),
                      child: Text('${item.qty}',
                          style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: AppColors.text)),
                    ),
                    _QtyBtn(icon: Icons.add, onTap: onIncrease),
                  ],
                ),
              ],
            ),
          ),

          // Price + remove
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              GestureDetector(
                onTap: onRemove,
                child: const Icon(Icons.close_rounded,
                    size: 18, color: AppColors.hintText),
              ),
              const SizedBox(height: 14),
              Text(
                'PKR ${(item.price * item.qty).toStringAsFixed(0)}',
                style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.text),
              ),
            ],
          ),
        ],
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
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.border),
        ),
        child: Icon(icon, size: 13, color: AppColors.text),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;
  const _SummaryRow(
      {required this.label, required this.value, this.valueColor});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: const TextStyle(
                fontSize: 14, color: AppColors.secondaryText)),
        Text(value,
            style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: valueColor ?? AppColors.text)),
      ],
    );
  }
}
