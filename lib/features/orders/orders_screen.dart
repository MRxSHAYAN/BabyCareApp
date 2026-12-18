import 'package:flutter/material.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  static const _orders = [
    _Order(
      id: '#BC-10234',
      date: 'Jul 12, 2025',
      items: 3,
      total: '\$41.00',
      status: 'Delivered',
      statusColor: Color(0xFF34C99B),
    ),
    _Order(
      id: '#BC-10198',
      date: 'Jul 5, 2025',
      items: 2,
      total: '\$27.00',
      status: 'On the way',
      statusColor: Color(0xFF568BC6),
    ),
    _Order(
      id: '#BC-10155',
      date: 'Jun 28, 2025',
      items: 5,
      total: '\$68.50',
      status: 'Delivered',
      statusColor: Color(0xFF34C99B),
    ),
    _Order(
      id: '#BC-10120',
      date: 'Jun 14, 2025',
      items: 1,
      total: '\$12.00',
      status: 'Cancelled',
      statusColor: Color(0xFFFF6B6B),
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
                'My Orders',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1A1D1F),
                  letterSpacing: -0.4,
                ),
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: _orders.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (_, i) => _OrderCard(order: _orders[i]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Order {
  final String id;
  final String date;
  final int items;
  final String total;
  final String status;
  final Color statusColor;
  const _Order({
    required this.id,
    required this.date,
    required this.items,
    required this.total,
    required this.status,
    required this.statusColor,
  });
}

class _OrderCard extends StatelessWidget {
  final _Order order;
  const _OrderCard({required this.order});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(order.id,
                  style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1A1D1F))),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: order.statusColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  order.status,
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: order.statusColor),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(color: Color(0xFFF0F2F5), height: 1),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.calendar_today_outlined,
                  size: 14, color: Color(0xFF8A929E)),
              const SizedBox(width: 6),
              Text(order.date,
                  style: const TextStyle(
                      fontSize: 13, color: Color(0xFF8A929E))),
              const Spacer(),
              const Icon(Icons.shopping_bag_outlined,
                  size: 14, color: Color(0xFF8A929E)),
              const SizedBox(width: 6),
              Text('${order.items} items',
                  style: const TextStyle(
                      fontSize: 13, color: Color(0xFF8A929E))),
              const Spacer(),
              Text(order.total,
                  style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1A1D1F))),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            height: 42,
            child: OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Color(0xFFE0E6ED), width: 1.5),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text(
                'View Details',
                style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A1D1F)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

