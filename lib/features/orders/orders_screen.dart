import 'package:flutter/material.dart';
import 'package:babycare/app/theme/app_colors.dart';

class _Order {
  final String id;
  final String date;
  final int itemCount;
  final String total;
  final String status;
  final Color statusColor;
  final IconData statusIcon;
  const _Order({
    required this.id,
    required this.date,
    required this.itemCount,
    required this.total,
    required this.status,
    required this.statusColor,
    required this.statusIcon,
  });
}

const _orders = [
  _Order(
    id: '#TBH-10234',
    date: 'Jul 12, 2025',
    itemCount: 3,
    total: 'PKR 4,100',
    status: 'Delivered',
    statusColor: AppColors.success,
    statusIcon: Icons.check_circle_rounded,
  ),
  _Order(
    id: '#TBH-10198',
    date: 'Jul 5, 2025',
    itemCount: 2,
    total: 'PKR 2,700',
    status: 'On the way',
    statusColor: AppColors.primary,
    statusIcon: Icons.local_shipping_rounded,
  ),
  _Order(
    id: '#TBH-10155',
    date: 'Jun 28, 2025',
    itemCount: 5,
    total: 'PKR 6,850',
    status: 'Delivered',
    statusColor: AppColors.success,
    statusIcon: Icons.check_circle_rounded,
  ),
  _Order(
    id: '#TBH-10120',
    date: 'Jun 14, 2025',
    itemCount: 1,
    total: 'PKR 1,200',
    status: 'Cancelled',
    statusColor: AppColors.error,
    statusIcon: Icons.cancel_rounded,
  ),
];

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 18, 20, 16),
              child: Text(
                'My Orders',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: AppColors.text,
                  letterSpacing: -0.5,
                ),
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                itemCount: _orders.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (_, i) => _OrderCard(order: _orders[i]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  final _Order order;
  const _OrderCard({required this.order});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {},
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top row: order ID + status badge
              Row(
                children: [
                  Expanded(
                    child: Text(
                      order.id,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.text,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: order.statusColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(order.statusIcon,
                            size: 12, color: order.statusColor),
                        const SizedBox(width: 5),
                        Text(
                          order.status,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: order.statusColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),
              const Divider(height: 1, color: AppColors.divider),
              const SizedBox(height: 12),

              // Meta row: date · items · total
              Row(
                children: [
                  const Icon(Icons.calendar_today_outlined,
                      size: 13, color: AppColors.hintText),
                  const SizedBox(width: 5),
                  Text(
                    order.date,
                    style: const TextStyle(
                        fontSize: 12, color: AppColors.secondaryText),
                  ),
                  const SizedBox(width: 16),
                  const Icon(Icons.inventory_2_outlined,
                      size: 13, color: AppColors.hintText),
                  const SizedBox(width: 5),
                  Text(
                    '${order.itemCount} ${order.itemCount == 1 ? 'item' : 'items'}',
                    style: const TextStyle(
                        fontSize: 12, color: AppColors.secondaryText),
                  ),
                  const Spacer(),
                  Text(
                    order.total,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppColors.text,
                    ),
                  ),
                ],
              ),

              // Show "Track order" only for in-transit orders
              if (order.status == 'On the way') ...[
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 38,
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.location_on_outlined, size: 15),
                    label: const Text('Track Order'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryLight,
                      foregroundColor: AppColors.primary,
                      elevation: 0,
                      textStyle: const TextStyle(
                          fontSize: 13, fontWeight: FontWeight.w600),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
